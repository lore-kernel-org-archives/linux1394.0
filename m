From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <150179692684.20031121195946@php-site.de>
Subject: asynchronous read and notification
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 21 11:00:04 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Linux1394-Group,

Scince  2 days I am evaluating the IEEE1394 subsystem for Linux. Thanx
to  all  of  you.  Actually,  I  am trying to get data from a IEEE1394
device  via  asynchronous calls. I could find so much about isochonous
stuff  but  not  for  async.  My  main  problem  is  how to register a
message/callback/signal in the libraw (0.0.10) to signalize my a block
transfer.  And after that I would like to read this block normally, it
should   be   2K  with  my  device  -->  so  I  don't  ran  into  this
large-block-arm bug (probably, it's fixed in 0.0.10). With isochron it
should  be  no problem to do all this. Currently, I realized to send a
block via libraw1394. Everything works fine even the FCP_COMMANDs.
I read all articles on the page linux1394.org and all messages here in
this mailing list to asynchronous transfer but I did succeed. If you
could give me a hint or a small piece of code or just the function
names that are used to do such thing I would be very happy ;)

Thanx in advance
Matthias H=E4nel





