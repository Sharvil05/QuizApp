import 'package:flutter/material.dart';
void main(){

  runApp(const MyApp());

}
class MyApp extends StatelessWidget{
  
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){

    return MaterialApp(
      home: QuizApp(),
    );
  }
}

class QuizApp extends StatefulWidget{
  const QuizApp({super.key});

  @override
  State createState(){
    return _QuizAppState();
  }
}

class _QuizAppState extends State{

  List <Map> allQuestions=[
  {
    'question': "Who is known as the 'God of Cricket'?",
    'Option': ['Virat Kohli', 'Sachin Tendulkar', 'MS Dhoni', 'Rohit Sharma'],
    'correctAnswer': 1
  },
  {
    'question': "Which country has won the most ICC Cricket World Cups?",
    'Option': ['India', 'England', 'Australia', 'West Indies'],
    'correctAnswer': 2
  },
  {
    'question': "Who is the captain of the Indian cricket team in T20 as of 2024?",
    'Option': ['Hardik Pandya', 'Rohit Sharma', 'KL Rahul', 'Virat Kohli'],
    'correctAnswer': 1
  },
  {
    'question': "Which cricketer is known as 'Captain Cool'?",
    'Option': ['Ricky Ponting', 'MS Dhoni', 'Eoin Morgan', 'Kane Williamson'],
    'correctAnswer': 1
  },
  {
    'question': "What is the maximum number of overs in a One Day International (ODI) match per team?",
    'Option': ['20', '40', '50', '60'],
    'correctAnswer': 2
  },
  {
    'question': "Which bowler has taken the most wickets in international cricket?",
    'Option': ['Shane Warne', 'Anil Kumble', 'Muttiah Muralitharan', 'Wasim Akram'],
    'correctAnswer': 2
  },
  {
    'question': "Which country hosted the ICC World Cup 2023?",
    'Option': ['India', 'Australia', 'England', 'South Africa'],
    'correctAnswer': 0
  },
  {
    'question': "Which Indian cricketer is nicknamed 'Hitman'?",
    'Option': ['Virat Kohli', 'Shikhar Dhawan', 'Rohit Sharma', 'Ravindra Jadeja'],
    'correctAnswer': 2
  },
  {
    'question': "Who holds the record for the fastest century in ODI cricket?",
    'Option': ['AB de Villiers', 'Chris Gayle', 'Virender Sehwag', 'Sanath Jayasuriya'],
    'correctAnswer': 0
  },
  {
    'question': "Which stadium is known as the 'Home of Cricket'?",
    'Option': ['Eden Gardens', 'Lords', 'MCG', 'Wankhede'],
    'correctAnswer': 1
  }

  ];

  int currentQuestionIndex=0;
  int selectAnswerIndex = -1;
  bool isQuestionPage=true;
  int score =0; 

  
 WidgetStatePropertyAll<Color?>checkAnswer(int answerIndex){

  if(selectAnswerIndex!=-1){

    if(answerIndex==allQuestions[currentQuestionIndex]['correctAnswer']){
      
      if(selectAnswerIndex==answerIndex){
        score++;
      }
      return WidgetStatePropertyAll(Colors.green);

    }else if(selectAnswerIndex==answerIndex){
      return WidgetStatePropertyAll(Colors.red);

    }else{

      return WidgetStatePropertyAll(null);
    }
  }else{
     return WidgetStatePropertyAll(null);

    }
  }

  @override
  Widget build(BuildContext context){
    return quizAppPage();
  }
  Scaffold quizAppPage(){

    if(isQuestionPage==true){

       return Scaffold(
      appBar: AppBar(

        centerTitle: true,
        backgroundColor: Colors.blue,
        title: 
        Text("QuizApp",
        style:  TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w800,
          color: Colors.white
          ),
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 25,),
          Row(
            children: [
              SizedBox(width: 120,),
              Text(
                "Question : ${currentQuestionIndex+1}/${allQuestions.length}",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700
                ),
              ),
            ],
          ),
          SizedBox(height: 30,),
          
          Padding(
            padding: const EdgeInsets.only(left: 15.0,right: 15.0),
            child: Text(allQuestions[currentQuestionIndex]['question'],
            style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.purple),
            ),
          ),

          SizedBox(height: 40,),

          SizedBox(
            width: 320,
            height: 50,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: checkAnswer(0)
              ),
                onPressed: (){
                if(selectAnswerIndex==-1){

                  selectAnswerIndex=0;
                  setState(() {
                  });
                }
              }, 

              child: Text(

                allQuestions[currentQuestionIndex]['Option'][0],
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.black),
              ) 
            ),
          ),

          SizedBox(height: 10,),

          SizedBox(
            width: 320,
            height: 50,
            child: ElevatedButton(
              style: ButtonStyle(
              backgroundColor: checkAnswer(1)
            ),
            onPressed: (){

                if(selectAnswerIndex==-1){

                  selectAnswerIndex=1;
                  setState(() {
                    
                  });
                }
                
              }, 
              
              child: Text(

                allQuestions[currentQuestionIndex]['Option'][1],
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.black),
              )
            ),
          ),
          SizedBox(height: 10,),
          
          SizedBox(
            width: 320,
            height: 50,
              child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: checkAnswer(2)
              ),
              onPressed: (){

                if(selectAnswerIndex==-1){

                  selectAnswerIndex=2;
                  setState(() {
                    
                  });
                }
              }, 
              
              child: Text(
                allQuestions[currentQuestionIndex]['Option'][2],
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.black),
              ) 
            ),
          ),
          SizedBox(height: 10,),

          SizedBox(
            width: 320,
            height: 50,
              child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: checkAnswer(3)
              ),
              onPressed: (){

                if(selectAnswerIndex==-1){

                  selectAnswerIndex=3;
                  setState(() {  
                  });
                }
              }, 
              
              child: Text(
                allQuestions[currentQuestionIndex]['Option'][3],
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.black),
              )
            ),
          ),
          SizedBox(height: 10,),    
        ],
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 40),
        child: Row(
          children: [

            SizedBox(width: 310,),
        
            FloatingActionButton(
                onPressed: () {
                  if (selectAnswerIndex == -1) {
                     ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(
                        content: Text("Please select an option.",
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: Colors.white),
                        textAlign: TextAlign.center,),
                        duration: Duration(seconds: 2),
                        backgroundColor: Colors.red,
                      ),
                    );
                  } else {
                      if (currentQuestionIndex < allQuestions.length - 1) {
                               currentQuestionIndex++;
                               selectAnswerIndex = -1;
                      } else {
                        isQuestionPage = false;
                                 
                   }

              setState(() {});
           }
        },        
          backgroundColor: Colors.blue,
          child: Text(
                "Next",
               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            )
          ],
        ),
      ),
      
    );
    }else{

      return Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.blue,
          title: Text("Result",style: TextStyle(

            fontSize: 30,fontWeight: FontWeight.bold,
          ),
          
          ),
        ),
        body: Column(

          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Image.network("https://i.pinimg.com/736x/d9/2c/96/d92c96cfad31142fd8078942d686f69a.jpg",
              
              fit: BoxFit.cover,
              height: 400,      
              ),
            ),

            SizedBox(height: 20,),
            
            Container(
              height: 40,
              width: 260,

              decoration: BoxDecoration(
                border: Border.all(color: const Color.fromARGB(255, 12, 1, 1),width: 4),
                
              ),
              child:  Text(
                "Total Score : $score/${allQuestions.length}",
                style: TextStyle(fontSize: 25,fontWeight: FontWeight.w600,color: Colors.black),
                textAlign: TextAlign.center,
              ),

            ),
            SizedBox(height: 50,),
            
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.blue)
                
              ),

              onPressed: (){
              setState(() {
                  currentQuestionIndex = 0;
                  selectAnswerIndex = -1;
                  isQuestionPage = true;
                  score = 0;
                }
              );
              
            }, child: Text(
              "Restrat Quiz",
               style: TextStyle(fontSize: 25,color: Colors.white),
              )
            )
          ],
        ),
      );
    }
  }
}
