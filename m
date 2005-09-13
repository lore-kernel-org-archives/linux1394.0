Message-ID: <432720AA.7030806@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org>
In-Reply-To: <432708CA.4040803@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 11:56:20 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Dan Dennedy wrote:
> this thread soon. I believe the general approach to take here is that on 
> adding a device hotplog notifies userspace, which can prompt the user to 
> start some app (could be automated via a user-configured daemon). Then, 

Yes, this is what I also expected to happen. Currently I'm trying to get
my foot into the nodemgr.c, kobject_hotplug and hotplug scripts code. So
far, it was straight forward (apart from a kernel panic - damn null
pointers) and I have some basic understanding what happends where and
why. The resultung patch will most likely be very small.

cheers,
daniel




