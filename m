Message-ID: <432F1FD8.60208@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org> <432720AA.7030806@monom.org> <43273225.7000409@s5r6.in-berlin.de> <43273D6D.7010301@dennedy.org> <43289D9B.1080109@monom.org>
In-Reply-To: <43289D9B.1080109@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 19 13:31:21 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Dan Dennedy <dan@dennedy.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

So I have put something together. It is a first very rough version.
Mostly because I'm not a good script coder. But this is not important
at this point. It is more interesting to hear what is not so good
about my solution. You can find the files here[1].

What it does is:

1) module raw1394 is loaded
2) /etc/hotplug/ieee1394_protocol.agent is called
   ACTION == add: start ieee1394d daemon

3) bus reset occurs: ieee1394d is woken
4) ieee1394d calls all scripts installed in /etc/hotplug.d/ieee1394

5) module raw1394 unloaded
   ACTION == remove: stop ieee1394d daemon

Unfortunately, step 5) does not work because ieee1394d is depending on
raw1394 which is of course a circular dependency.

First I wanted to listen to the node add events but this will also not
work because the remove events will not be fired until ohci1394 and
ieee1394 module is unloaded.

cheers,
daniel

[1] http://www.monom.org/~wagi/freebob



