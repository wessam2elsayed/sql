import 'package:flutter/material.dart';
import 'package:sql/core/theme/app_colors.dart';
import 'package:sql/core/utiles/app_string.dart';
import 'package:sql/db/data_base_helper.dart';
import 'package:sql/model/model.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final taskController = TextEditingController();
  final descriptionController = TextEditingController();
 
 @override
  void dispose() {
    taskController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text(AppString.apptitle,
        style:  TextStyle(
          color: AppColors.white,
          fontSize: 30
        ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.purple,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.purple,
        onPressed: (){
          showModalBottomSheet(context: context, 
          builder: (context){
            return  Container(
              padding:const EdgeInsets.all(20),
              child: Column(
               
                children: [
                  
                  TextField(
                  controller: taskController,
                    decoration:const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Task"
                    ),
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: descriptionController,
                    decoration:const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Description"
                    ),
                  ),

                  const SizedBox(height: 10),
                  
                  ElevatedButton(onPressed: ()async {
                    await DataBaseHelper.instance.insertTask(
                      Model(
                        task: taskController.text,
                         description: descriptionController.text));
                         
                         setState(() { });
                          Navigator.pop(context);
                  },
                   child: const Text("Add")),

                   
                  ElevatedButton(onPressed: () {
                    Navigator.pop(context);
                  },
                   child: const Text("Cancel")),

                ],
              ),
            );
          });
        },
      child:const Icon(Icons.add,
      color: AppColors.white,),),
      
      body: FutureBuilder<List<Model>>(
        future: DataBaseHelper.instance.getTask(),
         builder: (context,snapShot){
             if(snapShot.connectionState==ConnectionState.done){
               return ListView.builder(
                itemCount: snapShot.data?.length?? 0,
                shrinkWrap: true,
                itemBuilder: (context, index) =>
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(width: double.infinity,
                   margin: const EdgeInsets.all(15),
                   decoration: BoxDecoration(
                    color: AppColors.lavander,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow:const [ BoxShadow(
                      color: Colors.black,
                      blurRadius: 20,
                      offset: Offset(10, 10)
                    )]
                  ),
                  child:  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Center(
                             child:  Text("task ${snapShot.data![index].task}",
                               style: const TextStyle(
                               color: AppColors.black,
                               fontSize: 20,
                               ),)),
                             IconButton(onPressed: ()async{
                              await DataBaseHelper.instance.deleteTask(snapShot.data![index].id!);
                              setState(() {
                                
                              });

                  
                             },
                              icon:const Icon(Icons.delete,
                              color: AppColors.red,))
                        ],
                        ),
                      Text("Description : ${snapShot.data![index].description}")
                                ],
                              ),
                            )
                            
                            ),
                ),
        
         );
       
      
          }else{
            return const Center(
              child: CircularProgressIndicator());
          }
         })

    );
  }
}