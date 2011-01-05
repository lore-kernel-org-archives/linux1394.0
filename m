Subject: RAW1394_ISO_ERROR
From: Armin Singer <asi@equicon.de>
Date: Wed, 05 Jan 2011 12:37:52 +0100
Message-Id: <1294227472.3220.418.camel@eqp026.equicon.de>
Mime-Version: 1.0
Reply-To: asi.rply00g000@equicon.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I am using libraw1394-2.0.5 for some image acquisition application.
It works well but with a little problem.
Returning RAW1394_ISO_ERROR from my callback routine for isochronous
data receiving causes havoc.
Doing some debugging (some hours) turned out a stack problem.
When returning RAW1394_ISO_ERROR, a later raw1394_read/ieee1349_read
could be left too early because the raw1394_loop_iterate in
SYNCFUNC_BODY_WO_RETURN reports just that error. (See readwrite.c for
this.)
Later on, another raw1394_loop_iterate tries to update stack variables
once defined by ieee1349_read which in fact are all gone.
Consequently, the stack is corrupted and the process dies because of
SIGSEGV.
What am I doing wrong? Of course, I need not return that
RAW1394_ISO_ERROR. Ignoring the call and pretending RAW1394_ISO_OK 
works.

Best regards,
Armin







