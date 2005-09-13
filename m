Message-ID: <432708CA.4040803@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org>
In-Reply-To: <43253E9F.5090806@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 10:14:21 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Daniel Wagner wrote:
> Stefan Richter wrote:
>> But don't have freebob client applications some sort of bus reset 
>> handler anyway?
> 
> No, currently the client application don't have any bus reset handler. 
> Well, this could also be a possible solution that the clients call the 
> device discovery code. But what happends if no application is running an 
> a bus reset occurs?

Sorry to be late to the discussion, but I have just completed a long and 
complicated relocation of my home. I hope to comment on other aspects of 
this thread soon. I believe the general approach to take here is that on 
adding a device hotplog notifies userspace, which can prompt the user to 
start some app (could be automated via a user-configured daemon). Then, 
the app should handle bus resets to detect changes. This is the approach 
I have taken in the past with some custom apps.

For example, Kino and Coriander uses bus reset handling to detect newly 
plugged cameras and let you start controlling them. It is a simple 
matter to write a hotplug script that on an add event starts Kino or 
Coriander. At least this used to work in 2.4 days, but I have not tried 
since being on kernel 2.6. Now, all of this is supposed to integrate 
someday with HAL and Project Utopia for many desktop environments, but I 
have not yet explored that either.



