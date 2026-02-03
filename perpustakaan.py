import mysql.connector
from flask import Flask, request, render_template, redirect, send_file, flash, url_for, session
from datetime import datetime
from fpdf import FPDF
import os

app = Flask(__name__)
app.secret_key = 'nanana'

db_config = {
    'host': 'localhost',
    'user': 'root',
    'password': '',
    'database': 'perpustakaan_rfid_naisha'
}

@app.route('/')
def home():
    return redirect(url_for('login_perpus'))

@app.route('/login', methods=['GET', 'POST'])
def login_perpus():
    error = ''
    if request.method == 'POST':
        username_naisha = request.form.get('username_naisha')
        password_naisha = request.form.get('password_naisha')
        try:
            conn = get_db_connection()
            cursor = conn.cursor(dictionary=True)
            cursor.execute(
                "SELECT * FROM tb_user_naisha WHERE username_naisha=%s AND password_naisha=%s",
                (username_naisha, password_naisha)
            )
            user = cursor.fetchone()
            cursor.close()
            conn.close()
            if user :
                session['loginnaisha'] = True
                session['username_naisha'] = user['username_naisha']
                session['password_naisha'] = user['password_naisha']

                return redirect(url_for('dashboard'))
            else :
                return render_template('login_perpus.html', error="Username atau Password Salah")
        except Exception as e:
            return f"Gagal koneksi ke database: {e}"
    return render_template('login_perpus.html')

@app.route('/dashboard')
def dashboard():
    if 'loginnaisha' not in session:
        return redirect(url_for('login_perpus'))

    return render_template('dashboard_perpus.html')

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login_perpus'))
    
if __name__ == '__main__':
    app.run(debug=True)