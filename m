From: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <19011571549.20031211220320@php-site.de>
Subject: Re: loop_iterate and pthreads
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 11 15:31:33 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Alex,

>> I got a new problem. I am using the rawlib in a custom library and I
>> am calling raw1394_loop_iterate from a pthread. This "C" library is
>> instanciated by a small QT proggy. I am doing nothing but to wait for
>> a click on a button. The pthread in the "C" library is startet when
>> the button is clicked. Everything works fine until the button handler
>> leaves it's scope. I assume the function raw1394_get_handle() hooks up
>> to the current thread and if the thread is lost the raw1394_handle is
>> lost too. Am I right? I know the raw driver is not thread safe but 
>> normally it should work until I call raw1394_loop_iterate twice. 
 
> It should work, it's the same as I do. 
> But I don't understand your description completely.
> You have a small app with a GUI with a button. When you click the button,
> inside your library a new thread 
> is started. And in this thread you are doing something with libraw1394 ?
The thread is just calling the loop_iterate function. The only
difference to your proggies is that I am using the ARM functionality.

After a little search in the list archive I found a post from Wang Zhi
http://sourceforge.net/mailarchive/message.php?msg_id=5256285

He  or  she had exactly the same problem like me. Unfortunately, there
was  no response :( Today, I found if I am calling the thread from the
main  QT  thread (That's what IEEE1394diag does) it works. But if I am
using the button handler the raw_handle gets lost. I built a small
proggy without rawlib and my software design worked indeed :( It seems
to me there is a bug. But I cannot find one in libraw. The program
crashes at raw1394_loop_iterate();

yours
Matthias




