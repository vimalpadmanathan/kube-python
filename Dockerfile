FROM python:3.9.13-slim-buster

#create working directory and install pip dependencies
WORKDIR /kube-python
COPY requirements.txt requirements.txt
#RUN pip3 install -r requirements.txt
RUN pip install --upgrade pip && pip install -r requirements.txt

#copy python project files from local to /hello-py image working directory
COPY . .

# Set environment variable for Flask app
ENV FLASK_APP=main.py
ENV FLASK_RUN_PORT=5000

#run the flask server  
# Expose the port Flask will run on
EXPOSE 5000
CMD [ "python3", "-m" , "flask", "run", "--host=0.0.0.0"]
