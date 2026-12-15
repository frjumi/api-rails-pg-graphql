# Удаление старых данных
Company.delete_all
Company.reset_pk_sequence

# Создание компаний
Company.create([
                 { name: 'MoGo', location: 'New York' },
                 { name: 'Wirkkle', location: 'London' },
                 { name: 'Artesis', location: 'Saint-Petersburg' },
                 { name: 'BuildEmpire', location: 'London' }
               ])


# Удаление старых данных
Job.delete_all
Job.reset_pk_sequence

# Создание вакансий
Job.create([
             { name: 'Sinatra React', place: 'Remote', company_id: 1 },
             { name: 'Ruby React', place: 'Contract', company_id: 2 },
             { name: 'React', place: 'Remote', company_id: 3 },
             { name: 'Node React', place: 'Permanent', company_id: 1 },
             { name: 'Ruby on Rails', place: 'Remote', company_id: 4 },
             { name: 'Node', place: 'Permanent', company_id: 4 },
             { name: 'Javascript CSS HTML', place: 'Permanent', company_id: 4 }
           ])


# Удаление старых данных
Geek.delete_all
Geek.reset_pk_sequence

# Создание соискателей
Geek.create([
              { name: 'Mike', stack: 'Sinatra React', resume: 'Sinatra and React developer' },
              { name: 'Alex', stack: 'Ruby React', resume: 'Ruby and React developer' },
              { name: 'Martha', stack: 'Rails', resume: 'Ruby on Rails developer' },
              { name: 'Juri', stack: 'Java', resume: 'Java developer' },
              { name: 'Andrew', stack: 'PHP', resume: 'PHP developer' },
              { name: 'Nina', stack: 'Node', resume: 'Node.js developer' },
              { name: 'Bob', stack: 'Front end', resume: 'Frontend developer' },
              { name: 'Kate', stack: 'PHP', resume: 'PHP developer' },
              { name: 'Boris', stack: 'Full stack', resume: 'Full stack developer' }
            ])


# Удаление старых данных
Apply.delete_all
Apply.reset_pk_sequence

# Создание откликов
Apply.create([
               { job_id: 1, geek_id: 1, read: true, invited: true },
               { job_id: 1, geek_id: 2, read: false, invited: false },
               { job_id: 5, geek_id: 5, read: true, invited: false },
               { job_id: 6, geek_id: 8, read: false, invited: false }
             ])