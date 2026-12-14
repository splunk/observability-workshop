import os
import weaviate
import logging

from flask import Flask, request
from langchain_nvidia_ai_endpoints import NVIDIAEmbeddings
from langchain_nvidia_ai_endpoints import ChatNVIDIA
from langchain_core.prompts import ChatPromptTemplate
from langchain_core.runnables import RunnablePassthrough
from langchain_core.output_parsers import StrOutputParser
from langchain_weaviate import WeaviateVectorStore
from opentelemetry import trace
from splunk_ao import otel

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = Flask(__name__)

# Send traces to Splunk Agent Observability as well. The span processor reads
# SPLUNK_AO_O11Y_TOKEN, SPLUNK_AO_REALM, SPLUNK_AO_PROJECT and SPLUNK_AO_AGENT_STREAM
# from the environment. We add it to the tracer provider that opentelemetry-instrument
# already created, so spans continue to go to the Splunk OpenTelemetry Collector too.
splunk_ao_span_processor = otel.SplunkAOSpanProcessor()
trace.get_tracer_provider().add_span_processor(splunk_ao_span_processor)

# Read environment variables
INSTRUCT_MODEL_URL = os.getenv('INSTRUCT_MODEL_URL') # i.e. http://localhost:8000/v1
EMBEDDINGS_MODEL_URL = os.getenv('EMBEDDINGS_MODEL_URL') # i.e. http://localhost:8001/v1

# connect to a LLM NIM at the specified endpoint, specifying a specific model
llm = ChatNVIDIA(base_url=INSTRUCT_MODEL_URL, model="meta/llama-3.2-1b-instruct")

# Initialize and connect to a NeMo Retriever Text Embedding NIM (nvidia/llama-3.2-nv-embedqa-1b-v2)
embeddings_model = NVIDIAEmbeddings(model="nvidia/llama-3.2-nv-embedqa-1b-v2",
                                   base_url=EMBEDDINGS_MODEL_URL)

prompt = ChatPromptTemplate.from_messages([
    ("system",
        "You are a helpful and friendly AI!"
        "Your responses should be concise and no longer than two sentences."
        "Do not hallucinate. Say you don't know if you don't have this information."
        "Answer the question using only the context"
        "\n\nQuestion: {question}\n\nContext: {context}"
    ),
    ("user", "{question}")
])

@app.route("/askquestion", methods=['POST'])
def ask_question():

    logger.info(f"Responding to question")
    try:
        data = request.json
        question = data.get('question')

        weaviate_client = weaviate.connect_to_custom(
            # url is:  http://weaviate.weaviate.svc.cluster.local:80
            http_host=os.getenv('WEAVIATE_HTTP_HOST'),
            http_port=os.getenv('WEAVIATE_HTTP_PORT'),
            http_secure=False,
            grpc_host=os.getenv('WEAVIATE_GRPC_HOST'),
            grpc_port=os.getenv('WEAVIATE_GRPC_PORT'),
            grpc_secure=False
        )

        # connect with the vector store that was populated earlier
        vector_store = WeaviateVectorStore(
            client=weaviate_client,
            embedding=embeddings_model,
            index_name="CustomDocs",
            text_key="page_content"
        )

        chain = (
            {
                "context": vector_store.as_retriever(),
                "question": RunnablePassthrough()
            }
            | prompt
            | llm
            | StrOutputParser()
        )

        # Get the schema which contains all collections
        schema = weaviate_client.collections.list_all()

        logger.info("Available collections in Weaviate:")
        for collection_name, collection_config in schema.items():
            print(f"- {collection_name}")

        response = chain.invoke(question)
        logger.info(response)

        weaviate_client.close()

        return response

    except Exception as e:
        logger.error(f"Error responding to question: {e}")
        return None