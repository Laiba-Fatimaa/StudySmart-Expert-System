
% =================================
% STUDYSMART EXPERT SYSTEM
% =================================

% 1. KNOWLEDGE BASE (FACTS)

daily_hours(4).
reported_workload(high).

stress_level(high).
mental_exhaustion(yes).

% task(Name, Type, Days, Hours, Importance)

task(ai_assignment, assignment, 7, 4, high).
task(networks_quiz, quiz, 9, 2, high).
task(database_project, project, 12, 8, medium).
task(writing_presentation, presentation, 10, 3, medium).
task(calculus_assignment, assignment, 14, 3, medium).


% 2. TIME CALCULATIONS

weekly_hours(H) :-
    daily_hours(D), H is D * 7.
total_task_hours(T) :-
    findall(H, task(_, _, _, H, _), List),sum_list(List, T).

% 3. TASK PRIORITY RULES

task_priority(Task, Priority) :-
    task(Task, _, Days, _, Importance),
    ( Days =< 3 -> Priority = urgent;
      Days =< 7, Importance = high -> Priority = high;
        Priority = medium).

% 4. TASK PRIORITY REPORT

show_tasks :-
    write('--TASK PRIORITY REPORT--'), nl,
    forall( task(Task, _, Days, _, _),(task_priority(Task, Priority),
         format('~w | Due in ~w days | ~w priority~n', [Task, Days, Priority]))
    ).

% 5. EXPLANATION FACILITY

explain_priority(Task) :-
    task(Task, _, Days, _, _),task_priority(Task, Priority),format('~w has ~w priority because it is due in ~w days.~n', [Task, Priority, Days]).


% 6. DEADLINE CONFLICT DETECTION

deadline_conflict(A, B) :-
    task(A, _, D1, _, _), task(B, _, D2, _, _), A @< B,
    Difference is abs(D1 - D2), Difference =< 2.
show_conflicts :-
    write('--DEADLINE ANALYSIS--'), nl,
    findall(A-B, deadline_conflict(A, B), List),( List = [] -> write('No close deadline conflicts found.');
        forall(member(A-B, List), format('Close deadlines: ~w and ~w~n', [A, B]))).


% 7. WORKLOAD ANALYSIS
workload_status(high) :-
    reported_workload(high), !.
workload_status(high) :-
    total_task_hours(T), weekly_hours(H), T > H, !.
workload_status(manageable).
show_workload :-
    workload_status(Status), format('Your academic workload is ~w.~n', [Status]).

% 8. STUDY TIME ANALYSIS
show_time :-
    total_task_hours(T),weekly_hours(H),
    format('Required study hours: ~w~n', [T]),
    format('Available weekly hours: ~w~n', [H]),
    ( T > H -> write('Warning: You need more study time.');
        write('Your available study time is sufficient.')),nl.

% 9. STUDENT WELL-BEING ANALYSIS
wellbeing_warning :-
    stress_level(high),  !.
wellbeing_warning :-
    mental_exhaustion(yes).
show_wellbeing :-
    ( wellbeing_warning -> write('You may be experiencing academic stress.'), nl,
        write('Take breaks and seek support if needed.') ;
        write('No stress warning reported.')),nl.

% 10. RECOMMENDATIONS
show_recommendations :-
    write('-- RECOMMENDATIONS --'), nl,
    write('1. Complete urgent tasks first.'), nl,
    write('2. Divide large projects into smaller tasks.'), nl,
    write('3. Follow a daily study schedule.'), nl,
    write('4. Take regular breaks and get enough sleep.'), nl.


% 11. MAIN EXPERT SYSTEM

run_studysmart :-
    nl,
    write('~"STUDYSMART ANALYSIS"~'), nl, nl,
    show_tasks,
    nl,
    show_conflicts,
    nl,
    write('--WORKLOAD ANALYSIS--'), nl,
    show_workload,
    show_time,
    nl,
    write('--WELL-BEING ANALYSIS--'), nl,
    show_wellbeing,
    nl,
    show_recommendations,
    nl,
    write('~~"ANALYSIS COMPLETED"~~'), nl.
