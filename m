Message-ID: <4B6586B0.2080406@s5r6.in-berlin.de>
Date: Sun, 31 Jan 2010 14:33:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Fix documentation of return values
	of	raw1394_start_ family of functions
References: <20100131015418.GA8312@gallifrey>
	<27dd34e61001301826p460d921aid20842cb1f917505@mail.gmail.com>
	<4B65522D.9000704@s5r6.in-berlin.de>
	<tkrat.5be5e27d27a563c5@s5r6.in-berlin.de>
	<20100131122939.GA845@gallifrey>
In-Reply-To: <20100131122939.GA845@gallifrey>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Dr. David Alan Gilbert" <dave@treblig.org>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Dr. David Alan Gilbert wrote:
> * Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
>> If running on top of the raw1394 kernel driver (any kernel version) or
>> on top of firewire-core (kernel version <= 2.6.29), raw1394_start_*
>> functions will return a value > 0 on success, not == 0.  Only with
>> firewire-core of kernel 2.6.30 or later, == 0 is returned on success.
>>
>> The exact value depends on which driver is used, on CPU architecture,
>> and on request payload size in case of some types of requests.  In any
>> case, only that the value is > or == 0 on success (but == -1 on
>> failure) is significant to libraw1394 client applications.
>>
>> This mismatch between documentation and implementation was already
>> present in older libraw1394 versions, including v1.x.  For the time
>> being, do not change the implementation, only adjust the documentation.
> 
> Thanks, I guess the change to the implementation would be as simple:
> 
> for example in the ieee1394_start_read the:
> 
>         return (int)write(handle->fd, &req, sizeof(req));
> 
> could change to:
> 
>         return -(write(handle->fd, &req, sizeof(req))!=sizeof(req));
> 
> I suppose in the original code the write() could in principal write nothing,
> return 0 and by the current definition that would be success.

The generic definition of write()'s return code is indeed that

	count = write(fd, buf, buf_size);

could yield 0 <= count <= buf_size on "success", and an application is
supposed to repeat the write if 0 <= count < buf_size.  However, on the
/dev/raw1394 character device file we can rely on count == buf_size on
success.  A write() to /dev/raw1394 will always either write all of the
buffer or fail with a return code of -1.  There will never be an
incomplete write() like there could be with a normal data file.

Hence, to make the library calls match their specification, the fix would be

	retval = write(handle->fd, &req, sizeof(req));

	return retval == -1 ? -1 : 0;

in various places in readwrite.c --- or your version above and

	retval = ioctl(fd, ioctl_nr, request);
	if (retval == -1)
		free(closure);

	return retval == -1 ? -1 : 0;

in fw.c, send_request().  *However*, fixing this up does not have real
value unless the library's .so name is changed also.  Otherwise, a new
application which relies on the previously wrongly documented (and after
such a fix also implemented) behaviour of success == 0 could be linked
to a library version which still returns nonzero on success.

On the other hand, an _old_ application which relies on the old
documentation would have been buggy in the first place.  Firstly, the
library developers would have to take the blame for such a bug, but
secondly, the application developer would have to be blamed for not
performing a single runtime test of this code path in his application.
:-)  This means that we can assume at this point that old applications
did not use a test for raw1394_start_read() == 0 as test for success.

BTW, it is surely reasonable for the remaining libraw1394 developers to
assume that no old application implemented raw1394_start_read() == CONST
with an experimentally determined value of CONST as a test for success.
As you pointed out earlier, the actual return value depends on factors
that the application programmer cannot foresee and control.

However, it could be that application programmers figured that they'd
use raw1394_start_read() > 0 as test for success, which would be a pity
because this is no longer true on recent firewire-core.

The only safe course of action for an application programmer is to test
for failure, not for success, since the documentation happened to get
the failure case exactly right.
-- 
Stefan Richter
-=====-==-=- ---= =====
http://arcgraph.de/sr/



