echo "=== Chèn dữ liệu mẫu ==="
python manage.py shell  <<EOF
from courses.models import Category, Course, Tag, Lesson

c1, _ = Category.objects.get_or_create(name='Software Engineering')
c2, _ = Category.objects.get_or_create(name='Artificial Intelligence')
c3, _ = Category.objects.get_or_create(name='Data Sciences')

co1 = Course.objects.create(subject='Introduction to SE', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709564625/feofvm4kpodv2nhrddru.png', category=c1)
co2 = Course.objects.create(subject='Software Testing', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', category=c1)
co3 = Course.objects.create(subject='Introduction to AI', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709630366/yc4imfbm19napfehbcai.jpg', category=c2)
co4 = Course.objects.create(subject='Machine Learning', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', category=c1)
co5 = Course.objects.create(subject='Deep Learning', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565672/vk0boxfs3uvhwckcnioq.png', category=c1)
co6 = Course.objects.create(subject='Python Programming', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', category=c3)
co7 = Course.objects.create(subject='Software Architecture', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565128/psev7ddpwaatfro7sdb8.png', category=c1)
co8 = Course.objects.create(subject='Natural Language Processing', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709646926/eb9sdsta698n3y4ttcy7.png', category=c2)
co11 = Course.objects.create(subject='Introduction to SE', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709564625/feofvm4kpodv2nhrddru.png', category=c1)
co12 = Course.objects.create(subject='Advanced Software Testing', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', category=c1)
co13 = Course.objects.create(subject='AI Techniques', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709630366/yc4imfbm19napfehbcai.jpg', category=c2)
co14 = Course.objects.create(subject='SE for Machine Learning', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', category=c1)
co15 = Course.objects.create(subject='Transfer Learning', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565672/vk0boxfs3uvhwckcnioq.png', category=c1)
co16 = Course.objects.create(subject='Advanced Python Programming', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', category=c3)
co17 = Course.objects.create(subject='Software Architecture Design', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565128/psev7ddpwaatfro7sdb8.png', category=c1)
co18 = Course.objects.create(subject='Advanced AI', description='demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709646926/eb9sdsta698n3y4ttcy7.png', category=c2)

t1, _ = Tag.objects.get_or_create(name='techniques')
t2, _ = Tag.objects.get_or_create(name='software')
t3, _ = Tag.objects.get_or_create(name='programming')

l1 = Lesson.objects.create(subject='SE Overview', content='Demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', course=co1)
l1.tags.add(t1)
l1.tags.add(t2)
l1.save()
l2 = Lesson.objects.create(subject='Software Analysis', content='Demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', course=co1)
l2.tags.add(t2)
l2.tags.add(t3)
l2.save()
l3 = Lesson.objects.create(subject='Software Design', content='Demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', course=co1)
l3.tags.add(t1)
l3.tags.add(t2)
l3.tags.add(t3)
l3.save()
l4 = Lesson.objects.create(subject='Black-box Testing', content='Demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', course=co2)
l5 = Lesson.objects.create(subject='White-box Testing', content='Demo', image='https://res.cloudinary.com/dxxwcby8l/image/upload/v1709565062/rohn1l6xtpxedyqgyncs.png', course=co2)

u1 = User.objects.create_user(first_name='Thanh', last_name='Duong', email='dhthanhqa@gmail.com', username='dhthanh', password='123456')
u2 = User.objects.create_user(first_name='Alex', last_name='Duong', email='dhthanhit@gmail.com', username='thanhduong', password='123456')


EOF