From: Bill Fink <billfink@mindspring.com>
Subject: Re: Newbie question
Message-Id: <20040504222855.68380f71.billfink@mindspring.com>
In-Reply-To: <000d01c43234$7d4b46b0$0100a8c0@d20317.tjgo.com>
References: <200405042224.i44MOZtL031881@einhorn.in-berlin.de>
	<000d01c43234$7d4b46b0$0100a8c0@d20317.tjgo.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  4 19:29:06 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Cesar <cdc.cdc@terra.com.br>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 4 May 2004, "Cesar" wrote:

> On  4 May, Cesar wrote:
> > maybe I could have the HD recording straight from the camera.
> 
> I think there are AV/C recorders (or whatever acronym applies to these
> devices). But a usual SBP-2 disk could not do this. SBP-2 targets
> (disks) read from and write to the memory of initiators
> (PCs) by means of asynchronous transactions on request of commands
> asynchronously sent by the initiator, whereas a DV camera streams data
> by isochronous transactions.
> 
> *** I thought that could be the case. Looking at libraw1394, I must give
> the receive functions a pointer to a memory location, so this means I
> can't send it right to the HD. But I was hoping there could be a
> work-around, because I know its possible. Maybe I don't have the right
> HD for this, as you pointed out... 

I don't know if this would be helpful or not for your application, but
you might want to check out the Linux sendfile() call which allows you
to transfer data between file descriptors within the kernel without
copying it to and from user space.  Here's an excerpt from the sendfile
man page:

       This  call copies data between one file descriptor and another.  Either
       or both of these file descriptors  may  refer  to  a  socket  (but  see
       below).   in_fd  should  be  a  file  descriptor opened for reading and
       out_fd should be a descriptor opened for writing.  offset is a  pointer
       to  a variable holding the input file pointer position from which send-
       file() will start reading data.  When sendfile() returns, this variable
       will  be set to the offset of the byte following the last byte that was
       read.  count is the number of bytes to copy between file descriptors.

       Because this copying is done within the  kernel,  sendfile()  does  not
       need to spend time transferring data to and from user space.

I haven't actually used sendfile() myself, but I ran across it a little
while ago, and thought it might be potentially useful.

						-Bill



