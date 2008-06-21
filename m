Message-ID: <485D18BF.3060409@s5r6.in-berlin.de>
Date: Sat, 21 Jun 2008 17:05:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: first shot at unified libraw1394
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>	
	<tkrat.1b52f3723bc94593@s5r6.in-berlin.de>	
	<48559F10.3090700@s5r6.in-berlin.de>
	<27dd34e60806151805j2942e4d0i80285b311b1e863d@mail.gmail.com>
In-Reply-To: <27dd34e60806151805j2942e4d0i80285b311b1e863d@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Sun, Jun 15, 2008 at 4:00 PM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> From commit 0ea462ae:
>>
>> --- a/configure.ac
>> +++ b/configure.ac
>> @@ -1,6 +1,6 @@
>>  # process this file with autoconf to get a configure script
>>
>> -AC_INIT(libraw1394, 1.3.0)
>> +AC_INIT(libraw1394, 2.0.0)
>>  AC_CONFIG_SRCDIR(src/raw1394.h)
>>  AM_CONFIG_HEADER(config.h)
>>
>> @@ -16,9 +16,9 @@ AC_C_CONST
>>  AC_C_BIGENDIAN
>>
>>  # set the libtool so version numbers
>> -lt_major=10
>> +lt_major=11
>>  lt_revision=0
>> -lt_age=2
>> +lt_age=3
>>
>>  AC_SUBST(lt_major)
>>  AC_SUBST(lt_revision)
>>
>>
>> I figure the increment of the major version is due to the removal of the
>> first generation isochronous API, isn't it?
> 
> Yes
...
> Libtool subtracts age from major to create a symbolic link named
> libraw1394.so.8 against which applications are typically linked. In
> this case, most apps will not need to be rebuilt. However, there can
> be something using the old iso api that will break without rebuild and
> it will not be obivous why. I have not yet decided if the age should
> be wound back to 0. What do you think?

I.e. libraw1394.so.8.2.0 has the old symbols and libraw1394.so.8.3.0 
lacks them.  If the symlink is diverted from the former to the latter, 
binaries linked against libraw1394.so.8 will throw an error like

$ foo: symbol lookup error: foo: undefined symbol: raw1394_iso_rcv

to stderr and quit.  I suppose the message may even be localized.  Is 
this error too obscure?  Of course stderr may be hidden to the user if 
he runs a GUI application.

> Input from distro-maintainers
> would be nice, but I'm not counting on it until after we've screwed
> up.

Distro maintainers may not care as much.  They would get build errors 
instead of linker errors for packages which they support (when they 
prepare a new release and rebuild packages which use the removed API). 
They should be mentally prepared for this to happen when they switch 
from a 1.x to a 2.x library.  Especially if they read release notes when 
they rebase onto new upstream versions...
-- 
Stefan Richter
-=====-==--- -==- =-=-=
http://arcgraph.de/sr/



