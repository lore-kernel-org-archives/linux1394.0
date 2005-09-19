Message-ID: <432F291E.5070905@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org> <432720AA.7030806@monom.org> <43273225.7000409@s5r6.in-berlin.de> <43273D6D.7010301@dennedy.org> <43289D9B.1080109@monom.org> <432F1FD8.60208@monom.org> <432F21D0.6000508@dennedy.org> <432F2567.9040901@monom.org>
In-Reply-To: <432F2567.9040901@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 19 14:10:20 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Daniel Wagner wrote:
>>What exactly does your application need to do that you can not 
>>do simply using a bus reset handler in your application and maintaining 
>>device state in your application's memory?
> 
> Indeed, I was too deep into the whole thing that I didn't see it is so
> simple :)

After a hotplug add appropriately starts freebob with jackd, the bus 
reset handler can do any number of things. For example, you can query 
the device to check for updates based upon the GUID or similar you are 
holding in memory. To check for removal and addition you can scan the 
/sys/bus/ieee1394 or /sys/class/ieee1394_node trees to see if your node 
with GUID still exists or to look for a new device based upon 
specifier_id and version.




