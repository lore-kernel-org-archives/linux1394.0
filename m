Message-ID: <3FFC8BF5.3080602@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: a userspace ioctl dilemna
References: <1073511349.8161.21.camel@kino.dennedy.org> <20040107214213.GA22832@codepoet.org> <1073514031.8155.50.camel@kino.dennedy.org> <20040107222641.GA23648@codepoet.org>
In-Reply-To: <20040107222641.GA23648@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 14:46:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Erik Andersen wrote:
> On Wed Jan 07, 2004 at 05:20:31PM -0500, Dan Dennedy wrote:
> 
>>On Wed, 2004-01-07 at 16:42, Erik Andersen wrote:
>>
>>>On Wed Jan 07, 2004 at 04:35:50PM -0500, Dan Dennedy wrote:
>>>
>>>>I have moved the popular userspace applications to the new ioctl scheme
>>>>since 2.6.0 is out and it is backwards compatible to 2.4.21 except for
>>>>one situation. Due to a type check in some distributed <asm/ioctl.h>,
>>>>the signature on VIDEO1394_TALK_QUEUE_BUFFER changed from
>>>>
>>>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
>>>>	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
>>>>		sizeof (struct video1394_queue_variable))
>>>>
>>>>in kernels 2.4.21 and 2.4.22, to
>>>>
>>>>#define VIDEO1394_TALK_QUEUE_BUFFER 	\
>>>>	_IOW ('#', 0x16, size_t)
>>>>
>>>>in kernels 2.6.0 (and 2.4.23?)
>>>>
>>>>Does anyone know of a workaround to make this change compatible between
>>>>the two iterations, or if at all?
>>>
>>>#undef _IOW then include either the 2.4.x definition of _IOW and
>>>the 2.4.x definition of VIDEO1394_TALK_QUEUE_BUFFER, or include
>>>the 2.6.x definition of _IOW and the 2.6.x definition of
>>>VIDEO1394_TALK_QUEUE_BUFFER.
>>
>>This does not work. As I dig into this deeper and understand the
>>problem, I understand now the macros compute a numeric identifier for
>>the ioctl call. So, basically, the numeric id has changed between
>>versions and I am screwed
> 
> 
> Umm, nope.  The numeric id for VIDEO1394_TALK_QUEUE_BUFFER is
> constant in both cases.  The only thing that has changed is the
> wrapper macros, which in 2.6.x add additional sanity checks for
> ensuring you are passing in the right sort of stuff.
> 
> Please do spend a moment and carefully unwind the macros for
> yourself if you don't believe me.
> 
> Or look at the asm.

Yeah, and the size_t that's there in 2.6 yields the same IOCTL value as the

#define VIDEO1394_TALK_QUEUE_BUFFER 	\
	_IOW ('#', 0x16, sizeof (struct video1394_wait) + \
		sizeof (struct video1394_queue_variable))

version, since sizeof(size_t) == sizeof(sizeof(struct {...})).  But if 
you're concerned about binary compatibility, the other IOCTL changes 
will give a new IOCTL numbers, and thus break binary compatibility.

Kristian



