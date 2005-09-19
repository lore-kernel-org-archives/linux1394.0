Message-ID: <432F2567.9040901@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org> <432720AA.7030806@monom.org> <43273225.7000409@s5r6.in-berlin.de> <43273D6D.7010301@dennedy.org> <43289D9B.1080109@monom.org> <432F1FD8.60208@monom.org> <432F21D0.6000508@dennedy.org>
In-Reply-To: <432F21D0.6000508@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 19 13:55:27 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

> What exactly does your application need to do that you can not 
> do simply using a bus reset handler in your application and maintaining 
> device state in your application's memory?

Indeed, I was too deep into the whole thing that I didn't see it is so
simple :)

I'll do it as you propose it. Hmm, maybe the complete freebob code could
put into a library instead of a seperated application...

cheers,
daniel




