Message-ID: <27dd34e60806151805j2942e4d0i80285b311b1e863d@mail.gmail.com>
Date: Sun, 15 Jun 2008 18:05:33 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: first shot at unified libraw1394
In-Reply-To: <48559F10.3090700@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<tkrat.1b52f3723bc94593@s5r6.in-berlin.de>
	<48559F10.3090700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jun 15, 2008 at 4:00 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
>> On 23 Apr, Dan Dennedy wrote:
>>>
>>> I have worked on unifying libraw1394 across legacy ieee1394 and the
>>> new firewire (juju). It is mostly working in preliminary tests with
>>> testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino.
>>
>> ...
>>>
>>> You can get the work in progress at
>>> git://dennedy.org/libraw1394.git
>
> From commit 0ea462ae:
>
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1,6 +1,6 @@
>  # process this file with autoconf to get a configure script
>
> -AC_INIT(libraw1394, 1.3.0)
> +AC_INIT(libraw1394, 2.0.0)
>  AC_CONFIG_SRCDIR(src/raw1394.h)
>  AM_CONFIG_HEADER(config.h)
>
> @@ -16,9 +16,9 @@ AC_C_CONST
>  AC_C_BIGENDIAN
>
>  # set the libtool so version numbers
> -lt_major=10
> +lt_major=11
>  lt_revision=0
> -lt_age=2
> +lt_age=3
>
>  AC_SUBST(lt_major)
>  AC_SUBST(lt_revision)
>
>
> I figure the increment of the major version is due to the removal of the
> first generation isochronous API, isn't it?

Yes

> Does this version number change create any problem regarding dependencies of
> libraw1394 client packages?  AFAICS all clients which do not use the old iso
> API are still binary compatible with the unified libraw1394.
>
> Since I have everything compiled and linked locally here instead of taken
> from binary packages, the implications of the library version numbers are
> rather mysterious to me.

Libtool subtracts age from major to create a symbolic link named
libraw1394.so.8 against which applications are typically linked. In
this case, most apps will not need to be rebuilt. However, there can
be something using the old iso api that will break without rebuild and
it will not be obivous why. I have not yet decided if the age should
be wound back to 0. What do you think? Input from distro-maintainers
would be nice, but I'm not counting on it until after we've screwed
up.

-- 
+-DRD-+



