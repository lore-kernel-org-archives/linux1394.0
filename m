Subject: Re: csr1212 and updating the config rom from user space
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3F4BC698.8050900@ict.tuwien.ac.at>
References: <1059500775.6711.1347.camel@stevek.acms.com>
	 <3F46333C.7000908@ict.tuwien.ac.at>
	 <1061575677.6662.221.camel@stevek.acms.com>
	 <3F4A3445.9090300@ict.tuwien.ac.at>
	 <1061920363.6662.574.camel@stevek.acms.com>
	 <3F4BC698.8050900@ict.tuwien.ac.at>
Message-Id: <1061934587.30117.30.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 26 14:51:42 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-08-26 at 13:44, Manfred Weihs wrote:
> >>I am not sure, if we could find other exceptions. The main question is: 
> >>If a device has some feature, let's assume printer capabilities. And 
> >>let's assume there are two different protocols (software interfaces) to 
> >>control a printer via IEEE 1394. If somebody writes a user space 
> >>application to control the printer, will there be one application 
> >>supporting both protocols or will there be two programs, one supporting 
> >>protocol A and one supporting protocol B.
> >>I think, it could be possible, that one application (supporting protocol 
> >>A) starts. I t will look for a printer instance directory. It will not 
> >>find one and add a new printer instance directory containing a unit 
> >>dirctory for protocol A. Then the second application is started. It will 
> >>find the instance directory and try to add a unit directory for protocol B.
> >>I think, it is reasonable to have two separate programs. An analogue 
> >>example: To export file systems over TCP networks we have several 
> >>separate servers: smbd, nfsd etc. There is no single fs-over-tcp-daemon. 
> >>So the situation here might be similar. 
> > 
> > 
> > Good point.  Definitely food for thought.  If an interface were to be
> > created that would allow a program/module to add a unit directory to an
> > instance directory created by a different program/module.  How would the
> > program/module adding a unit directory select an instance directory if
> > there were multiple instances of a given functionality?
> 
> I do not know. Probably the first one it finds?

One solution that requires no effort right now is to push the ability
and control for one program to add unit directories to another's
instance directory to the program that created the instance directory. 
Using your printer analogy, suppose a program is created that directly
controls a printer and understands 1394 printer protocol A.  Another
program could be written as an extension of the first program (sort of
like GIMP plug-ins) that would add support for 1394 printer protocol B. 
This would necessitate that the first program be written to allow
plug-ins or some other extension mechanism.

This method would also allow for a program to prevent other programs
from adding unit directories if such exclusion were desired.

I'd like to hear some other opinions on this as well.

Thanks,
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




