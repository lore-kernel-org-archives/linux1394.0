From: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <471345304.20031209202759@php-site.de>
Subject: loop_iterate and pthreads
In-Reply-To: <30530.1070953390@www66.gmx.net>
References: <20031208212442.GA29088@indigita.com>
 <30530.1070953390@www66.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  9 11:29:00 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi List,

I got a new problem. I am using the rawlib in a custom library and I
am calling raw1394_loop_iterate from a pthread. This "C" library is
instanciated by a small QT proggy. I am doing nothing but to wait for
a click on a button. The pthread in the "C" library is startet when
the button is clicked. Everything works fine until the button handler
leaves it's scope. I assume the function raw1394_get_handle() hooks up
to the current thread and if the thread is lost the raw1394_handle is
lost too. Am I right? I know the raw driver is not thread safe but
normally it should work until I call raw1394_loop_iterate twice.

Thanks in advance
Matthias

PS.: What's wrong with sourceforge? The list archive is broken since 9
days.





