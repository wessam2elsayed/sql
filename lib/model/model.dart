class Model {
  final int? id;
  final String task;
  final String description;
  

  Model({
    required this.task, 
  required this.description,
    this.id
   });

   Map<String,dynamic> toMap(){
    return{
      'id' : id,
      'task' : task,
      "description" : description
    };
   }

   factory Model.fromjson(Map<String,dynamic>json){
    return Model(
      id: json['id'],
      task: json['task'],
      description: json['description']
    );
   }
}