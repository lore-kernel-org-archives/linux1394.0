Message-ID: <432F21D0.6000508@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org> <432720AA.7030806@monom.org> <43273225.7000409@s5r6.in-berlin.de> <43273D6D.7010301@dennedy.org> <43289D9B.1080109@monom.org> <432F1FD8.60208@monom.org>
In-Reply-To: <432F1FD8.60208@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 19 13:39:27 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Daniel Wagner wrote:

> 3) bus reset occurs: ieee1394d is woken
> 4) ieee1394d calls all scripts installed in /etc/hotplug.d/ieee1394
>

This is bad. You've introduced a new daemon that reads the scripts in a 
directory belonging to the hotplug deamon. You are trying too hard to 
work at a low level proving a generic service for Linux 1394 bus reset 
handling instead of focusing on your application's needs for bus reset 
handling. What exactly does your application need to do that you can not 
do simply using a bus reset handler in your application and maintaining 
device state in your application's memory?




