# import flask 
from flask import *

# initialize the app 
app= Flask(__name__)

# define your route/endpoint
@app.route ("/api/home")
# define a function 
def home() :
    return jsonify({"Message" : "welcome to home" })
# products
@app.route("/api/products")
def products() :
    return jsonify({"message" : "welcome to products"})

# services
@app.route ("/api/services")
# define a function 
def services () :
    return jsonify({"message" : "welcome to services"})

# contacts 
@app.route ("/api/contact")
# define a function 
def contact () :
    return jsonify({"message" : "welcome to contact"})
 

 #shopping 
@app.route ("/api/shopping")
def shopping () :
    return jsonify({"message" : "welcome to shopping"})

#groceries 
@app.route ("/api/groceries")
def groceries () :
    return jsonify({"message" : "welcome to groceries"})

#addition
@app.route ("/api/addition",methods =["Post"])
def addition () :
    num1= request.form ["num1"]
    num2= request.form ["num2"]
    answer=int(num1)+int(num2)
    return jsonify({"sum" : answer})

#subtraction
@app.route ("/api/subtraction",methods=["Post"]) 
def subtraction () :
    num1=request.form ["num1"]
    num2= request.form ["num2"]
    answer=int(num1)-int(num2)
    return jsonify ({"sub" : answer })


#multiplication
@app.route ("/api/multiplication",methods=["Post"]) 
def  multiplication () :
    num1=request.form ["num1"]
    num2= request.form ["num2"]
    answer=int(num1)*int(num2)
    return jsonify ({"multiply" : answer })


#division
@app.route ("/api/division",methods=["Post"]) 
def division () :
    num1=request.form ["num1"]
    num2= request.form ["num2"]
    answer=int(num1)/int(num2)
    return jsonify ({"Div" : answer })

#simple interest
@app.route("/api/simpleinterest",methods=["Post"])
def simpleinterest () :
    p =request.form ["p"]
    r =request.form ["r"]
    t =request.form ["t"]
    answer=int(p)*int(r)*int(t)
    return jsonify ({"interest" : answer })








# run the app 
app.run (debug=True)