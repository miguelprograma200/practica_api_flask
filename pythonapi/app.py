from flask import Flask,jsonify, render_template,request,redirect,url_for,flash #importaciones
import pymysql
import pymysql.cursors
from flask_cors import CORS
app = Flask(__name__)
CORS(app)

CORS(app, origins=["http://localhost:62384/","http://192.168.10.212"])

app.secret_key =  '12'

def connect_to_db():
    return pymysql.connect (
        host= 'localhost',
        user= 'root',
        passwd='',
        database='api_base',
        cursorclass=pymysql.cursors.DictCursor,
        ssl_disabled=True
    )

# Endpoint para consultar la lista de todos los clientes
@app.route('/datos/categorias', methods=['GET'])
def consultar_todos_los_categorias():
    try:
        conn = connect_to_db()
        cur = conn.cursor()
        cur.execute("SELECT * FROM categorias")
        lista_categoria= cur.fetchall()
       
        return jsonify(lista_categoria)
    except Exception as e:
       
        return jsonify({'mensaje': 'Error al obtener los categoria', 'error': str(e)}), 500
    finally:
        if 'cur' in locals() and cur is not None:
            cur.close()
        if 'conn' in locals() and conn is not None:
            conn.close()

# coches mostrar datos

@app.route('/datos/productos', methods=['GET'])
def consultar_todos_los_productos():
    try:
        conn = connect_to_db()
        cur = conn.cursor() 
        cur.execute("SELECT * FROM productos")
        lista_producto = cur.fetchall()
        return jsonify(lista_producto)
    except Exception as e:
        return jsonify({'mensaje': 'Error al obtener los productos', 'error': str(e)}), 500
    finally:
        if 'cur' in locals() and cur is not None:
            cur.close()
        if 'conn' in locals() and conn is not None:
            conn.close()


#ruta API PARA AGREGAR  clientes consumo de api con flutter
@app.route('/api/categorias', methods=['GET'] )
def api_add_categoria_desde_url():
    try:
       id_categoria = request.args.get('id_categoria')
       nombre_categoria = request.args.get('nombre_categoria')
       estado = request.args.get('estado')

       if not all([id_categoria,nombre_categoria,estado]):
           return jsonify({'error': 'faltan campos obligatorios en base de datos'}), 400
       
       conn = connect_to_db()
       cur = conn.cursor()
       cur.execute("""
             INSERT INTO categorias (id_categoria,nombre_categoria,estado)
                   VALUES (%s,%s,%s)   
                   """, (id_categoria,nombre_categoria,estado))
       conn.commit()
       new_id = cur.lastrowid
       cur.close()
       conn.close()
       return jsonify({'messge': 'categoria agregada desde URL', 'id':new_id}), 201
        
    except Exception as e:
      return jsonify({'error':str(e)}), 500
    

#api de agregar coche  con python para registrar en flutter
@app.route('/api/productos', methods=['GET'])
def api_add_productos_desde_url():
    try:
        id_producto = request.args.get('id_producto')    
        nombre_producto = request.args.get('nombre_producto')
        precio = request.args.get('precio')
        descripcion = request.args.get('descripcion')

        if not all([id_producto,nombre_producto,precio,descripcion]):
             
             return jsonify({'error': 'faltan campos obligatorios'}), 400
        
        conn = connect_to_db()
        cur = conn.cursor()
        cur.execute("""
            INSERT INTO productos (id_producto,nombre_producto,precio,descripcion)
             VALUES (%s, %s, %s, %s)
      """, (id_producto,nombre_producto,precio,descripcion))
        
        conn.commit()
        new_id = cur.lastrowid
        cur.close()
        conn.close()
        return jsonify({'messge': 'producto agregado desde URL', 'id': new_id }), 201
     
    except Exception as e:
        return jsonify({'error': str(e)}),500
    
if __name__ ==   '__main__':
    app.run(host='0.0.0.0', debug=True, port=5001)