FROM python:3.11
USER root

RUN mkdir /backend
WORKDIR /backend
COPY requirements.txt ./

RUN pip install --upgrade pip
RUN pip install -r requirements.txt
RUN pip install --upgrade stanza torch transformers

# Install OpenJDK-21 and Ant
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        openjdk-21-jdk \
        ant && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
    
# Set environment variables
ENV TOKENIZERS_PARALLELISM false

# Download Spacy English model
RUN python -m spacy download en_core_web_sm

# Download Spacy Japanese model
RUN python -m spacy download ja_core_news_sm