Course_Units=["Engineering Mathematics III",
    "Mechanics of materials",
    "Computer Programing",
    "material science",
    "marine power plant",
    "ship stability";];

CUs_Number=length(Course_Units);

Marks = zeros(1, CUs_Number);

for index = 1:CUs_Number
    Marks(index) = input(['Enter your mark for ', Course_Units{index}, ': ']);
end

disp('Your Marks:');
disp(Marks);

Grade = zeros(1,CUs_Number);
GradingRange=[80,75,70,65,60,55,50;];
GradingSystem=[5,4.5,4,3.5,3,2.5,2,0;];

for index = 1:CUs_Number
    current_mark = Marks(index); 
    Grade(index) = GradingSystem(end);
    
    for g = 1:length(GradingRange)
        if current_mark >= GradingRange(g)
            Grade(index) = GradingSystem(g);
            break;                           
        end
    end
end

disp('Your Grades:');
disp(Grade);

Credit_Units=[4 4 4 4 4 4;];

Total_CUs=sum(Credit_Units,"all","double");

CGPA=(Grade*Credit_Units')/Total_CUs;
disp("Your CGPA is: '")
disp(CGPA)