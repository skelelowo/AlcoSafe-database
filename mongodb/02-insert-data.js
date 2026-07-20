
db.drinks.insertMany([
  {
    "name": "Cerveza Rubia 330ml",
    "alcohol_level": 5.0,
    "drink_type": {
      "name": "Cerveza",
      "description": "Bebidas fermentadas a base de cebada y otros cereales."
    }
  },
  {
    "name": "Cerveza IPA 500ml",
    "alcohol_level": 6.5,
    "drink_type": {
      "name": "Cerveza",
      "description": "Bebidas fermentadas a base de cebada y otros cereales."
    }
  },
  {
    "name": "Vino Tinto Copa",
    "alcohol_level": 13.5,
    "drink_type": {
      "name": "Vino",
      "description": "Bebidas fermentadas a partir de la uva."
    }
  },
  {
    "name": "Shot de Tequila",
    "alcohol_level": 40.0,
    "drink_type": {
      "name": "Destilados",
      "description": "Licores con alto porcentaje de alcohol como Vodka, Ron, Tequila."
    }
  }
]);

var user1 = db.users.insertOne({
  "email": "juan.perez@email.com",
  "password": "hash_pwd_secure_1",
  "profile": {
    "name": "Juan",
    "last_name": "Pérez",
    "brith_date": ISODate("1990-05-15T00:00:00Z"),
    "weight": 80.5,
    "height": 1.75,
    "gender": "Masculino"
  },
  "consumption_goals": {
    "description": "No pasar de 2 cervezas el fin de semana",
    "start_date": ISODate("2026-07-01T00:00:00Z"),
    "end_date": ISODate("2026-07-31T00:00:00Z"),
    "status": true
  },
  "recommendations": {
    "message": "Recuerda beber un vaso de agua por cada bebida alcohólica.",
    "date": "2026-07-08"
  }
});

var user2 = db.users.insertOne({
  "email": "maria.gomez@email.com",
  "password": "hash_pwd_secure_2",
  "profile": {
    "name": "María",
    "last_name": "Gómez",
    "brith_date": ISODate("1995-08-22T00:00:00Z"),
    "weight": 62.0,
    "height": 1.65,
    "gender": "Femenino"
  },
  "consumption_goals": {
    "description": "Cero alcohol por un mes",
    "start_date": ISODate("2026-07-01T00:00:00Z"),
    "end_date": ISODate("2026-08-01T00:00:00Z"),
    "status": true
  },
  "recommendations": {
    "message": "¡Vas muy bien con tu meta de cero alcohol! Mantente firme.",
    "date": "2026-07-09"
  }
});

var user3 = db.users.insertOne({
  "email": "carlos.mendoza@email.com",
  "password": "hash_pwd_secure_3",
  "profile": {
    "name": "Carlos",
    "last_name": "Mendoza",
    "brith_date": ISODate("1988-11-02T00:00:00Z"),
    "weight": 90.0,
    "height": 1.80,
    "gender": "Masculino"
  },
  "consumption_goals": {
    "description": "Reducir consumo en fiestas",
    "start_date": ISODate("2026-06-01T00:00:00Z"),
    "end_date": ISODate("2026-06-30T00:00:00Z"),
    "status": false
  },
  "recommendations": {
    "message": "Alternar tus tragos con comida reduce el impacto del alcohol.",
    "date": "2026-07-05"
  }
});

db.consumption_sessions.insertMany([
  {
    "user_id": user1.insertedId,
    "start_time": ISODate("2026-07-08T22:00:00Z"),
    "end_time": ISODate("2026-07-09T02:00:00Z"),
    "emotional_states": {
      "name": "Alegre",
      "description": "Celebrando un logro laboral",
      "moment": "Antes de empezar"
    },
    "consumption_records": {
      "quantity": 2,
      "date_time": ISODate("2026-07-08T23:30:00Z"),
      "estimated_bac": 0.06,
      "drink": {
        "name": "Cerveza Rubia 330ml",
        "alcohol_level": "5.0"
      },
      "alerts": {
        "message": "Tu nivel de alcohol en sangre está subiendo. Considera parar."
      }
    }
  },
  {
    "user_id": user3.insertedId,
    "start_time": ISODate("2026-07-09T21:00:00Z"),
    "end_time": null,
    "emotional_states": {
      "name": "Estresado",
      "description": "Día largo en la oficina",
      "moment": "Al inicio"
    },
    "consumption_records": {
      "quantity": 2,
      "date_time": ISODate("2026-07-09T21:15:00Z"),
      "estimated_bac": 0.09,
      "drink": {
        "name": "Shot de Tequila",
        "alcohol_level": "40.0"
      },
      "alerts": {
        "message": "Límite legal excedido. No conduzcas bajo ninguna circunstancia."
      }
    }
  }
]);

db.consumption_logs.insertMany([
  {
    "user_id": user1.insertedId.toString(),
    "date": ISODate("2026-07-08T00:00:00Z"),
    "observation": "Reunión informal de trabajo",
    "consumption_details": {
      "quantity": "2",
      "consumption_time": ISODate("2026-07-08T22:30:00Z")
    }
  },
  {
    "user_id": user3.insertedId.toString(),
    "date": ISODate("2026-07-09T00:00:00Z"),
    "observation": "Cena de aniversario",
    "consumption_details": {
      "quantity": "1",
      "consumption_time": ISODate("2026-07-09T21:45:00Z")
    }
  }
]);
