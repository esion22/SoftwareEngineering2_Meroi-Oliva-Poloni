// to check:
// - a student/company can only file a complaint of an internship they were involved in
// - a student can take part in an internship he received from recommendation
//   or the student must appear in the recommendedStudents of the company offering the internship
// - a university can handle complaints only of students enrolled in itself

enum Bool {True, False}

//a user can be a Student, Company or University
abstract sig User {}

//a student is enrolled in a University and has some recommended internships and at most one internship he is taking part in
sig Student extends User{
	enrolledIn: one University,
	var recommendedInternship: some Internship,
	var takingPart: lone Internship
} { takingPart != none implies takingPart not in recommendedInternship }

//a company has a set of recommended students
sig Company extends User{
	recommendedStudents: set Student,
} {  some i : Internship | i.offeredBy = this and (no s: Student | s in recommendedStudents and s.takingPart = i) }

//every University needs to handle complaints and always has at least one student enrolled
sig University extends User{
	isHandling: set Complaint
} { some s : Student | s.enrolledIn = this }


//an internship is always offered by a company and can either be ongoing or ended
sig Internship{
	offeredBy: one Company,
	var isEnded: one Bool
}


abstract sig Complaint{}

//every student complaint is about an internship
sig StudentComplaint extends Complaint{
	writtenBy: one Student,
	about: one Internship
}

//every company complaint is about one student
sig CompanyComplaint extends Complaint{
	writtenBy: one Company,
	about: one Student
}

//students can write complaints only on internship they took part in
fact onlyUsefulStudentComplaints {
	all sc: StudentComplaint | always (once sc.about = (sc.writtenBy).takingPart)
}

//companies can write complaints only about students that took part in an internship the offered
fact onlyUsefulCompanyComplaints {
	all cc: CompanyComplaint | always (once cc.writtenBy = ((cc.about).takingPart).offeredBy)
}

//Universities handle all complaints written by its students
fact UniversityHandlesStudentComplaints {
	always (all u: University |
		(all sc: StudentComplaint | ((sc.writtenBy).enrolledIn = u implies sc in u.isHandling) and (sc in u.isHandling implies (sc.writtenBy).enrolledIn = u)))
}

//Universities handle all complaints written by companies about student enrolled in itself
fact UniversityHandlesCompanyComplaints {
	always (all u: University |
		(all cc: CompanyComplaint | ((cc.about).enrolledIn = u implies cc in u.isHandling) and (cc in u.isHandling implies (cc.about).enrolledIn = u)))
}



//DYNAMIC PART	

//once an internship finishes, no student can take part in it or have it recommended
pred finishingInternship [i: Internship] {
	i.isEnded = False
	i.isEnded' = True
	(all s: Student | i not in ((s.recommendedInternship))' and (i not in (s.takingPart)')
	and (all s2: Student | s2 != s implies s2 = s2'))
}

//in order to initiate an internship it must not be ended
pred initiatingInternship [i: Internship, s: Student] {
	i in s.recommendedInternship
	i.isEnded = False
	s.takingPart = none
	(s.takingPart)' = i
	(all s1: Student | s1 != s implies s1 = s1')
}

//no student can take part in an ended internship
fact noOneCanTakeFinishedInternship {
	always (all i: Internship |
		i.isEnded = True implies no s: Student | 
			s.takingPart = i or i in s.recommendedInternship) 
}

//before taking part in an internship it must have been recommended to the student or the student must have been recommended by the company offering it
fact beforeTakingPartInRecommended {
	always (all i: Internship | all s: Student | 
		(s.takingPart = i implies once (i in s.recommendedInternship))
		or once
		(s in (i.offeredBy).recommendedStudents))
}

//what can happen during the execution of the model
fact systemBehaviour {
	(some s: Student | s.takingPart = none)
	(all i1: Internship | i1.isEnded = False)
	always (
	(one i2: Internship | finishingInternship[i2])
	or
	(one i3: Internship | one s: Student | 
		(before s.takingPart = none) 
		and i3.isEnded = False 
		and initiatingInternship[i3, s]))
	always not (finishingInternship[Internship] and initiatingInternship[Internship, Student])
}

//no one interacts with ended internship
assert noInteractionWithEndedInternship {
	always (
		all i: Internship| i.isEnded = True implies (no s: Student | s.takingPart = i
		and i in s.recommendedInternship and initiatingInternship[i, s])
	)
}

//all complaints are being handled
assert noLeftComplaint {
	always (
		all c: Complaint | one u: University | c in u.isHandling
	)
}

run {
	#Student = 2
	#Company = 2
	#University = 2
	#StudentComplaint > 0
	#CompanyComplaint > 0
	#Internship = 4
} for 6

//check noInteractionWithEndedInternship 

//check foreverEndedInternship 

//check noLeftComplaint 




