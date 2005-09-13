Message-ID: <43273225.7000409@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org> <432720AA.7030806@monom.org>
In-Reply-To: <432720AA.7030806@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 13:12:17 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net
Cc: Daniel Wagner <wagi@monom.org>, Dan Dennedy <dan@dennedy.org>

Daniel Wagner wrote:
> Dan Dennedy wrote:
>> I believe the general approach to take here is that on 
>> adding a device hotplog notifies userspace, which can prompt the user to 
>> start some app (could be automated via a user-configured daemon). Then, 
> 
> Yes, this is what I also expected to happen. Currently I'm trying to get
> my foot into the nodemgr.c, kobject_hotplug and hotplug scripts code. So
> far, it was straight forward (apart from a kernel panic - damn null
> pointers) and I have some basic understanding what happends where and
> why. The resultung patch will most likely be very small.

I think what Dan meant was to rely only on the already available hotplug 
"add" event. That event starts a daemon. You could put all high-level 
protocol knowledge into such a daemon as you like. And the daemon could 
shut itself down as soon as all relevant external nodes were removed.

Daniel Wagner wrote on 2005-09-11:
> Until now the device 
> discovering part was running as daemon waiting for something to happen on the 
> 1394 bus. As Jody McInyre noted this will most likely not be accept by any 
> distro. A possible solution would be using the hotplug mechanism.

There are still software distribution related problems remaining: First 
and foremost, you add dependency on a new kernel feature. Furthermore 
you still need to provide enhanced hotplug scripts.
-- 
Stefan Richter
-=====-=-=-= =--= -==-=
http://arcgraph.de/sr/



