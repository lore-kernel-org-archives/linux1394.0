Message-ID: <49651B4D.1080708@s5r6.in-berlin.de>
Date: Wed, 07 Jan 2009 22:14:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-cdev ABI: multiple DMA buffers per fd, multiple iso contexts
	per fd
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<496501A5.5050907@s5r6.in-berlin.de>
In-Reply-To: <496501A5.5050907@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
>> Still not done though:
>>   - Add ioctl to deallocate an isochronous context.
>>   - Allow more than one isochronous context per fd.
> 
> Maybe we don't really want to do these two things.

Here is what I understood about it:

The juju character device file interface lets you
  - create an IT or IR DMA context by ioctl(),
  - create a DMA buffer by mmap(), which also blends the buffer
    into the application process's address space,
  - queue any parts of the buffer for DMA.

For each opened fd, the application can only create on context and can
only call mmap() once.

Furthermore, the buffer's mapping into the process address space can be
removed at any time with munmap(), and the IR DMA context and buffer
memory allocation will be freed only by close().

We /could/ extend the capabilities of this interface as such:
  - Allow mmap() to be called more than once, i.e. allow any number of
    DMA buffers per fd.
  - Allow more than one IR DMA context to be created per fd.
  - The allowed relationships between buffers and contexts could be
      - a buffer can only be used in one context,
        or
        a buffer can be used in any number of contexts,
    and on the other hand
      - a context may only use one buffer,
        or
        a context may use any number of buffers
    depending on how much complexity we are prepared to accept in the
    driver's internal bookkeeping.

The code necessary for all this would basically consist of
  - functions to add, look up, and remove contexts and buffers,
  - counting the references from contexts to buffers.  The lifetime
    of a buffer memory allocation must encompass the lifetimes of
    all contexts which used this buffer.
As you can see from the latter point, a context needs to keep track of
all the buffers from which it ever got some data queued.  Furthermore,
the ABI would have to be changed to a little extent (upwards-compatibly
extended):  The context creation ioctl and mmap would lose their
restriction to be unavailable after first invocation, and an ioctl for
context deallocation would be added.

Now, this additional driver complexity can only be justified if on the
other hand it allows for considerably simpler userspace code or for
application features which wouldn't be possible otherwise.

AFAIU nothing of this would be interesting to libraw1394, and thus for
any libraw1394 based applications including current ffado.

AFAIU nothing of this would be interesting to libdc1394.

Would it in any way be attractive for a hypothetical future
firewire-cdev-native ffado?  (Now we are already hypothesizing --- maybe
ffado's future with juju is in ALSA, not in firewire-cdev...)

Or are there applications out there which would really benefit from m:n
buffers:contexts per fd instead of 1:1 buffer:context per fd?

Thanks for comments,
-- 
Stefan Richter
-=====-==--= ---= --===
http://arcgraph.de/sr/



