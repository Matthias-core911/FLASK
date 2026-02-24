# import flask 
from flask import *

import pymysql 
import os 

# initialize the app 
app=Flask(__name__)

# configure the upload folder
app.config["UPLOAD_FOLDER"]="static/images"

# def your route/endpoint

@app.route ("/api/signup",methods =["POST"])
# define function to signup 
def signup () :
    #get user inputs from the form 
    username= request.form["username"] 
    email= request.form ["email"]
    password=request.form["password"]
    phone= request.form["phone"]
    # print the user info in terminal 
    print("our username is", username)
    print("our email is", email)
    print("our password is", password)
    print("our phone is", phone)


    # establish connection to database 
    connection = pymysql.connect(host="localhost", user="root", password="",database="higgssokogarden")


    # define your cursor 
    cursor= connection.cursor()
    # define sql to insert 
    sql= "insert into users (username, email, password,phone) values(%s, %s, %s, %s)"
    # define your data  
    # NB: Its the user inpit from step 3 
    data=(username,email,password,phone)
    # execute/run query 
    cursor.execute(sql, data)

    # save changes/commit
    connection.commit()

    # return response to the user 
    return jsonify({"message" : "signup succesfull"})






# signin/login
# def your route/endpoint 
@app.route ("/api/signin",methods=["POST"])

# def function 
def login () :

    # get user inputs from the form 
    email=request.form["email"]
    password=request.form["password"]

    # establish connection with the database 
    connection=pymysql.connect(host="localhost", database="higgssokogarden",
    user="root",password="")

    # def your cursor cursor
    cursor=connection.cursor (pymysql.cursors.DictCursor)

    # sql select 
    sql="select * from users where email=%s and password=%s"

    # def your data 
    data=(email,password)

    # execute/run querry 
    cursor.execute(sql,data)

    # check if user exists 
    if cursor.rowcount ==0 :
        return jsonify({"message" : "signin failed"})

    else:
    # fetch the user 
        user=cursor.fetchone ()
        return jsonify({"message" : "signin successfull", "user":user })



# def your route 
@app.route("/api/addproduct", methods=["POST"])

# def function 
def addproduct() : 

# get user inputs from the form 
    product_name=request.form["product_name"]
    product_description=request.form["product_description"]
    product_cost=request.form["product_cost"]
    product_photo=request.files["product_photo"]
    
    # get file name
    filename=product_photo.filename

    # specify where image will be saved 
    photopath=os.path.join(app.config["UPLOAD_FOOLDER"],filename)

    # save the photo
    product_photo.save(photopath)

    # establish connection with the database 
    connection = pymysql.connect(host="localhost", user="root", password="",database="higgssokogarden")


    # define your cursor 
    cursor= connection.cursor()

    # define sql to insert 
    sql= "insert into product_details (product_name,product_description,product_cost,product_photo) values(%s, %s, %s, %s)"

    # define your data  
    data=(product_name,product_description,product_cost,filename)

    # execute query 
    cursor.execute(sql,data)

    # save changes/commit
    connection.commit()

    # return response to the user 
    return jsonify({"message" : "product added succesfull"})

 # get/fetch  products
 # def your route 
@app.route("/api/getproducts")
 # define your function 
def getproducts () :
        
        # connection to database
        connection=pymysql.connect(host="localhost", user="root", password="",database="higgssokogarden")
        # define the cursor 
        cursor =connection.cursor (pymysql.cursors.DictCursor)
        # define sql 
        sql="select * from product_details"
        # execute query 
        cursor.execute(sql)
        # fetch all products 
        allproducts=cursor.fetchall ()
        return jsonify(allproducts)

# add spareparts
# def your route
@app.route("/api/addspareparts", methods=["POST"])

# def function 
def addspareparts () :
    #  get inputs from form 
    name=request.form["name"]
    brand=request.form["brand"]
    compatibility=request.form["compatibility"]
    warranty=request.form["warranty"]
    price=request.form["price"]
    stock=request.form["stock"]
    photo=request.files["photo"]

     # get file name
    filename=photo.filename

    # specify where image will be saved 
    photopath=os.path.join(app.config["UPLOAD_FOLDER"],filename)

    # save the photo
    photo.save(photopath)

    # establish connection with the database 
    connection = pymysql.connect(host="localhost", user="root", password="",database="higgssokogarden")

    # define your cursor 
    cursor= connection.cursor()
     # define sql to insert 
    sql= "insert into spareparts (name,brand,compatibility,warranty,price,stock,photo) values(%s, %s, %s, %s,%s,%s,%s)"

    # define your data  
    data=(name,brand,compatibility,warranty,price,stock ,filename)

    # execute query 
    cursor.execute(sql,data)

    # save changes/commit
    connection.commit()

    # return response to the user 
    return jsonify({"message" : "sparepart added succesfull"})
    

   
# get/fetch  products
 # def your route 
@app.route("/api/getspareparts")
 # define your function 
def getspareparts () :
        
        # connection to database
        connection=pymysql.connect(host="localhost", user="root", password="",database="higgssokogarden")
        # define the cursor 
        cursor =connection.cursor (pymysql.cursors.DictCursor)
        # define sql 
        sql="select * from spareparts"
        # execute query 
        cursor.execute(sql)
        # fetch all products 
        allspareparts=cursor.fetchall ()
        return jsonify(allspareparts)







# run the app 
app.run(debug=True)