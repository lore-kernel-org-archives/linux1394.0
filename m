Message-ID: <27dd34e60810251215n38b8d9bei5fef1d7559519839@mail.gmail.com>
Date: Sat, 25 Oct 2008 12:15:18 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: iso in juju
In-Reply-To: <4902D7F6.9040204@joow.be>
MIME-Version: 1.0
References: <1224264622.1465.45.camel@dcm.evryx.com> <48F8EACC.2060803@joow.be>
	<48FB09B6.2050807@s5r6.in-berlin.de> <48FB166F.9010009@joow.be>
	<27dd34e60810241434t6597a8f2yb08f215b2da565c7@mail.gmail.com>
	<4902D7F6.9040204@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On Sat, Oct 25, 2008 at 1:25 AM, Pieter Palmers <pieterp@joow.be> wrote:
> Dan Dennedy wrote:
>>
>> On Sun, Oct 19, 2008 at 4:13 AM, Pieter Palmers <pieterp@joow.be> wrote:
>>>
>>> I wouldn't know. I do know that I plan to remove the iec61883 dependency
>>> from FFADO and implement the CMP stuff internally. That's the only part
>>> of it we use and it's a bit stupid to keep a dependency for that. If
>>> only to get rid of the connection warning it prints which confuses the
>>> users.
>>
>> You have not complained loudly enough to me about it to motivate me to
>> remove it! Out of sight; out of mind. Is this the one that suggests
>> manually setting the channel?
>
> Indeed.
>
> Sorry about not complaining hard enough ;).

Hey, I just commited a change to libiec61883 svn. Basically, it
converts every warning in cmp.c that contains "manually set the
channel" into a debug message (which is off by default).



