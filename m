Message-ID: <405E3661.9000209@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: libraw1394 misc fixes
References: <405DE3ED.6060709@bitplanet.net> <405E1578.3060601@ict.tuwien.ac.at>
In-Reply-To: <405E1578.3060601@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 16:44:01 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Manfred,

Thanks for your feedback, you raise a lot of good points.

Manfred Weihs wrote:
> Kristian H=F8gsberg wrote:
>=20
>>     - m4 macros need stricter quoting
>=20
> Just as a matter of interest: Why do we need this stricter quoting and=20
> in which cases will it work better than before (without stricter quoting)?

This was introduced with automake 1.8.  Apparently this version parses=20
m4 files more that once, in which case the unquoted macro name used in=20
the second instance of the AC_DEFUN will expand to the definition.  When=20
you run aclocal from automake 1.8 you get lots of warnings.  See this=20
link for more details:

   http://sources.redhat.com/automake/automake.html#Extending%20aclocal

>> With these changes make dist works again and you can build an rpm from=20
>> the tar.gz file.  So far it's pretty trivial, but this last bit=20
>> requires concensus:
>>
>>     - bump libraw1394 version to 1.1.0
>=20=20
> since I was the first one who suggested this, I  of course agree that we=
=20
> have to bump version to 1.1.0.
>=20
> It would be nice, if we have some new features to justify a new major=20
> number, but anyway because of the inconsistency of the version number in=
=20
> configure.ac, we have to release 1.1.0 soon.

There has been quite a few changes since the 0.10.1 release, check svn log.

>> Index: libraw1394.spec.in
...
>> +Summary: Streaming library for IEEE1394
>> +BuildRequires: openjade
>=20
> Summary and BuildRequirements look like copy&paste from somewhere else=20
> and need to be fixed.

Ok the Summary was pasted from libiec61883 (doh), but the BuildRequires=20
is original confusion.  Should be

	$ rpm -qf /usr/bin/db2html
	docbook-utils-0.6.13-7

of course.

I'll reply to the rest of your mail later, I'm of for bed now.

Kristian



