From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <471345304.20031209202759@php-site.de>
Subject: Re: loop_iterate and pthreads
Message-ID: <22662.1071039757@www59.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  9 23:03:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

> Hi List, 
>  
> I got a new problem. I am using the rawlib in a custom library and I 
> am calling raw1394_loop_iterate from a pthread. This "C" library is 
> instanciated by a small QT proggy. I am doing nothing but to wait for 
> a click on a button. The pthread in the "C" library is startet when 
> the button is clicked. Everything works fine until the button handler 
> leaves it's scope. I assume the function raw1394_get_handle() hooks up 
> to the current thread and if the thread is lost the raw1394_handle is 
> lost too. Am I right? I know the raw driver is not thread safe but 
> normally it should work until I call raw1394_loop_iterate twice. 
 
It should work, it's the same as I do. 
But I don't understand your description completely. 
You have a small app with a GUI with a button. When you click the button,
inside your library a new thread 
is started. And in this thread you are doing something with libraw1394 ? 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





