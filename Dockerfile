FROM python:3.10.4-slim-bullseye

# set environment variable
ENV PIP_DISABLE_PIP_VERSION_CHECK=1
ENV PYTHONDONOTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# set work directory
WORKDIR /bookstore

# install dependency
COPY ./requirements.txt .
RUN pip install -r requirements.txt

# copy project
COPY . .
