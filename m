Message-ID: <47BC7210.7040300@control.lth.se>
Date: Wed, 20 Feb 2008 19:31:44 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>		<1203446333.28871.8.camel@aries.csail.mit.edu>		<47BC48A1.2010105@control.lth.se>	<47BC51C9.6000102@control.lth.se>		<1203524791.21593.31.camel@pisces.mit.edu>		<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>
	<47BC6E15.9000001@control.lth.se>
In-Reply-To: <47BC6E15.9000001@control.lth.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Anders Blomdell wrote:
> David Moore wrote:
>> On Wed, 2008-02-20 at 17:37 +0100, Anders Blomdell wrote:
>>>> When in-kernel allocation is implemented, it will probably be done with
>>>> a separate ioctl because many applications might need to know the
>>>> channel number before they allocate the iso context.  Also, it will need
>>>> additional arguments that create_iso_context doesn't provide, such as a
>>>> list of acceptable channel numbers.  Finally, it will need to be
>>>> coordinated with a method of bandwidth allocation as well.  All those
>>>> requirements will motivate the need for a new ioctl.
>>> OK, tell me what is needed, and I'll give it a try.
>>>
>> Okay, I'll try to lay out the issues here.  Kristian or Stefan, please
>> chime in if I miss something:
>>
>> 1.  In its simplest form we would need an ioctl for allocating a
>> channel, allocating bandwidth, deallocating a channel, and deallocating
>> bandwidth.  I haven't thought it through fully whether that should be 1
>> ioctl, 2, or 4.
> Should create_iso_context then check that the file descriptor has allocated the
> channel that is specified?
BTW: shouldn't ioctl_create_iso_context check if client->iso_context is non NULL
before allocating a new one (as long as the driver only supports one iso_context)?

The code as is, (IMHO) looks as if multiple calls to ioctl_create_iso_context
will leak memory.

/Anders

-- 
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden



