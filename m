Message-ID: <4A8DC15E.7080701@s5r6.in-berlin.de>
Date: Thu, 20 Aug 2009 23:34:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux1394.org
References: <20090804155426.GV10404@ltw.loris.tv>	<9A3C6C675A5C783E9251E0BE@[10.0.0.199]>
	<87vdkifoxe.fsf@monat.inf.tu-dresden.de>
In-Reply-To: <87vdkifoxe.fsf@monat.inf.tu-dresden.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Julian Stecklina wrote:
> Kenneth Porter <shiva@sewingwitch.com> writes:
>> I'm about to embark on a project that will likely use libraw1394 and I was 
>> hoping to start going through the documentation.
[...]
> Depending on the demands of your usecase, I would suggest using the
> firewire-cdev interface directly. It is actually quite easy to do
> so.

Indeed.  Among else, the firewire-cdev interface lets applications make 
use of the kernel's FireWire node ID tracking, config ROM cache etc..
In this regard, the ancient raw1394/ libraw1394 interface forces 
application programs to re-implement what's already in the kernel.

> The documentation is currently hidden in the corresponding header
> file linux/firewire-cdev.h, which should be installed by a recent kernel
> headers package.

The interface had a revision bump in v2.6.30 due to some additions 
mostly in the isochronous department.
http://lxr.linux.no/#linux+v2.6.30/include/linux/firewire-cdev.h

For people who are primarily into asynchronous I/O, the same file in its 
first revision may be useful as a quicker read. (less distractions ;-)
http://lxr.linux.no/#linux+v2.6.29/include/linux/firewire-cdev.h

The gist:

For each FireWire node with an active link layer and general config ROM, 
the kernel maintains a /dev/fw[0-9]* character device file (usually 
created and deleted by udev).  You use ioctl() to get information about 
the node, send requests or responses, etc..  poll() or epoll() is used 
to wait for incoming events, e.g. inbound responses or requests.  And 
read() is used to pick those events up.

The available set of ioctls and events is obvious from the header file. 
Isochronous I/O additionally involves an mmap()ed buffer.

For now, there is not a lot of published example application code out 
there which uses this interface.  There is of course the code of the two 
libraries...
http://libdc1394.git.sourceforge.net/git/gitweb.cgi?p=libdc1394/libdc1394;a=blob;f=libdc1394/dc1394/juju/control.c
http://dennedy.org/cgi-bin/gitweb.cgi?p=dennedy.org/libraw1394.git;a=blob;f=src/fw.c
...but I don't know if this can serve as a good inspiration to 
application developers.

Here are some small examples: 
http://cgit.freedesktop.org/~krh/juju/tree/test
Could be though that they don't run out-of-the-box because they are from 
before the drivers and interface were merged into the mainline kernel.
-- 
Stefan Richter
-=====-==--= =--- =-=--
http://arcgraph.de/sr/



