Message-ID: <48559F10.3090700@s5r6.in-berlin.de>
Date: Mon, 16 Jun 2008 01:00:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: first shot at unified libraw1394
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<tkrat.1b52f3723bc94593@s5r6.in-berlin.de>
In-Reply-To: <tkrat.1b52f3723bc94593@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

> On 23 Apr, Dan Dennedy wrote:
>> I have worked on unifying libraw1394 across legacy ieee1394 and the
>> new firewire (juju). It is mostly working in preliminary tests with
>> testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino.
> ...
>> You can get the work in progress at
>> git://dennedy.org/libraw1394.git

 From commit 0ea462ae:

--- a/configure.ac
+++ b/configure.ac
@@ -1,6 +1,6 @@
  # process this file with autoconf to get a configure script

-AC_INIT(libraw1394, 1.3.0)
+AC_INIT(libraw1394, 2.0.0)
  AC_CONFIG_SRCDIR(src/raw1394.h)
  AM_CONFIG_HEADER(config.h)

@@ -16,9 +16,9 @@ AC_C_CONST
  AC_C_BIGENDIAN

  # set the libtool so version numbers
-lt_major=10
+lt_major=11
  lt_revision=0
-lt_age=2
+lt_age=3

  AC_SUBST(lt_major)
  AC_SUBST(lt_revision)


I figure the increment of the major version is due to the removal of the 
first generation isochronous API, isn't it?

Does this version number change create any problem regarding 
dependencies of libraw1394 client packages?  AFAICS all clients which do 
not use the old iso API are still binary compatible with the unified 
libraw1394.

Since I have everything compiled and linked locally here instead of 
taken from binary packages, the implications of the library version 
numbers are rather mysterious to me.
-- 
Stefan Richter
-=====-==--- -==- =----
http://arcgraph.de/sr/



