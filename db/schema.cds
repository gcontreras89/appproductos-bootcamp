namespace AppProductosProCode;
using { cuid, managed, Currency } from '@sap/cds/common';

@assert.unique: { nombre: [nombre] }
entity Productos : cuid, managed {
  nombre: String(100) @mandatory;
  descripcion: String(500);
  precio: Decimal(10,2);
  Currency: Currency;
  cantidadStock: Integer;
  proveedor: Association to Proveedores;
  compras: Association to many Compras on compras.producto = $self;
}

@assert.unique: { nombre: [nombre] }
entity Proveedores : cuid {
  nombre: String(100) @mandatory;
  telefono: String(15);
  direccion: String(200);
  productos: Association to many Productos on productos.proveedor = $self;
}

entity Compras : cuid {
  fecha: Date;
  total: Decimal(10,2);
  Currency: Currency;
  cantidad: Integer;
  cliente: Association to Clientes;
  producto: Association to Productos;
}

@assert.unique: { nombre: [nombre] }
entity Clientes : cuid {
  nombre: String(100) @mandatory;
  telefono: String(15);
  puntosFidelidad: Integer;
  compras: Association to many Compras on compras.cliente = $self;
}

