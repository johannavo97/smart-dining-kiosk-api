from flask_sqlalchemy import SQLAlchemy
import datetime

db = SQLAlchemy()


class Contact(db.Model):
    __tablename__ = 'contacts'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    address = db.Column(db.String(256), nullable=False)
    city = db.Column(db.String(128), nullable=False)
    state = db.Column(db.String(128), nullable=False)
    zip_code = db.Column(db.String(20), nullable=False)
    
    def __init__(self, address: str, city: str, state: str, zip_code: str):
        self.address = address
        self.city = city
        self.state = state
        self.zip_code = zip_code
    
    def serialize(self):
        return {
            'id': self.id,
            'address': self.address,
            'city': self.city,
            'state': self.state,
            'zip_code': self.zip_code
        }
        

class User(db.Model):
    __tablename__ = 'users'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    contact_id = db.Column(db.Integer, db.ForeignKey('contacts.id'), nullable=True)
    name = db.Column(db.String(128), nullable=False)
    email = db.Column(db.String(128), unique=True, nullable=False)
    password = db.Column(db.String(128), nullable=False)
    
    contact = db.relationship('Contact', backref='user', uselist=False)
    
    def __init__(self, name: str, email: str, password: str, contact_id: int):
        self.name = name
        self.email = email
        self.password = password
        self.contact_id = contact_id
    
    def serialize(self):
        return {
            'id': self.id,
            'contact_id': self.contact_id,
            'name': self.name,
            'email': self.email
        }


class Table(db.Model):
    __tablename__ = 'tables'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    user_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable=True)
    capacity = db.Column(db.Integer, nullable=False)
    checked_in = db.Column(db.DateTime, nullable=True)
    status = db.Column(db.String(20), nullable=False, default='available')
    
    user = db.relationship('User', backref='table', uselist=False)
    
    def __init__(self, capacity: int, user_id: int, checked_in: datetime.datetime, status: str = 'available'):
        self.capacity = capacity
        self.user_id = user_id
        self.checked_in = checked_in
        self.status = status
    
    def serialize(self):
        return {
            'id': self.id,
            'user_id': self.user_id,
            'capacity': self.capacity,
            'checked_in': self.checked_in.isoformat() if self.checked_in else None,
            'status': self.status
        }


class Item(db.Model):
    __tablename__ = 'items'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    name = db.Column(db.String(128), nullable=False)
    description = db.Column(db.String(256), nullable=True)
    unit_price = db.Column(db.Numeric(10, 2), nullable=False)
    status = db.Column(db.Boolean, default=True)
    
    def __init__(self, name: str, description: str, unit_price: float, status: bool = True):
        self.name = name
        self.description = description
        self.unit_price = unit_price
        self.status = status
    
    def serialize(self):
        return {
            'id': self.id,
            'name': self.name,
            'description': self.description,
            'unit_price': float(self.unit_price),
            'status': self.status
        }


tables_items = db.Table(
    'tables_items',
    db.Column('id', db.Integer, primary_key=True, autoincrement=True),
    db.Column('table_id', db.Integer, db.ForeignKey('tables.id'), nullable=False),
    db.Column('item_id', db.Integer, db.ForeignKey('items.id'), nullable=False),
    db.Column('order_time', db.DateTime, nullable=False),
    db.Column('quantity', db.Integer, nullable=False),
    db.Column('discount', db.Numeric(5, 2), default=0),
    db.Column('total_price', db.Numeric(10, 2), nullable=False)
)   

class Payment(db.Model):
    __tablename__ = 'payments'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    table_id = db.Column(db.Integer, db.ForeignKey('tables.id'), nullable=False, unique=True)
    payment_method = db.Column(db.String(50), nullable=False)
    amount = db.Column(db.Numeric(10, 2), nullable=False)
    checked_out = db.Column(db.DateTime, nullable=False)
    
    table = db.relationship('Table', backref='payment', uselist=False)
    
    def __init__(self, table_id: int, payment_method: str, amount: float, checked_out: datetime.datetime):
        self.table_id = table_id
        self.payment_method = payment_method
        self.amount = amount
        self.checked_out = checked_out
    
    def serialize(self):
        return {
            'id': self.id,
            'table_id': self.table_id,
            'payment_method': self.payment_method,
            'amount': float(self.amount),
            'checked_out': self.checked_out.isoformat()
        }
    
    