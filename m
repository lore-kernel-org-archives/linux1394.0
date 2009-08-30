Message-ID: <4A9A6E15.8070701@s5r6.in-berlin.de>
Date: Sun, 30 Aug 2009 14:18:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Usage of host Firewire addresses
References: <F46643AC387B849CF1C3D107@[10.170.7.6]>
In-Reply-To: <F46643AC387B849CF1C3D107@[10.170.7.6]>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> How are host "addresses" (in Firewire space) typically used? (I think of 
> them as similar to ports in UDP.)
> 
> I'm using Firewire as an industrial fieldbus, with a single kind of device, 
> so I don't have to worry about collision with what other kinds of devices 
> are doing, but I do need to worry about assumptions in the host driver.
> 
> (The original system was RS232-based, and Firewire was used for more speed.)
> 
> My vendor's device receives commands via asynch write and then sends a 
> reply (with a sensor reading or command-started acknowledgement, for 
> example) by making an asynch write to an address in host space. The address 
> is based on the device's serial number (Flashed by customer, ie. me) which 
> was extracted by the host software as the low bits of the GUID at startup.

I.e. this protocol uses device-dependent known addresses.

> This scheme was chosen (I think) because the original host software author 
> didn't realize the source node information was available, so the only way 
> to know "who" sent the message in a system with multiple devices was by 
> looking at what address on the host was written.

On the other hand, the 16bit node ID may change non-deterministically 
from bus generation to bus generation.  Hence all protocols with 
peer-to-peer traffic need to determine the identity of a peer and its 
node ID again in each bus generation == after each bus reset.

> (I can see now how to have 
> it listen on only one address, but how do other applications negotiate for 
> host addresses?)

FCP (Function Control Protocol, per IEC 61883-1) uses known registers 
which are shared between all sending nodes, and between all receiving 
units or agents:  FCP_Command and FCP_Response.  Who is talking to who 
is established based on sender node ID and on a subunit ID in the 
payload which is written to the FCP_Command or FCP_Response register. 
Since these registers are 512 bytes wide, they allow to transfer some 
data per FCP transaction as command payload or response payload. 
However, most FCP based applications transfer most of the data 
isochronously (video and audio streams, addressed to a channel number 
instead of node ID | host address).

IIDC (IIDC 1394-based Digital Camera Specification, a.k.a. DCAM) uses 
only registers in the camera, no registers in the camera controller. The 
base address of these registers is 0xffff,f000,0000 plus an offset which 
is announced in the configuration ROM of the camera.  The registers are 
only used for control and status; data transfer happen isochronously.

SBP-2 (Serial Bus Protocol, i.e. SCSI over 1394) uses small registers at 
the target (e.g. storage device), slightly bigger registers as buffers 
for "operation request blocks" (ORBs) and status blocks at the initiator 
(e.g. PC with a desktop OS), and large buffers for data transfer at the 
initiator or at a third node.

An SBP-2 target provides a Management_Agent register at 0xffff,f000,0000 
plus an offset which is announced in the configuration ROM of the 
target.  The Management_Agent register is 64 bits wide.  At the 
beginning of a session, an initiator provides a login ORB within its 
memory space and writes the address of this ORB to the target's 
Management_Agent register.  The orb contains, among else, the address of 
a buffer for login response and an address for a status FIFO.  The 
target reads the login ORB from the address received vie 
Management_Agent register, writes response data to the address specified 
in the ORB, and writes status to the status FIFO to conclude this SBP-2 
transaction.

The login response contains among else a login ID to be used by the 
initiator in subsequent SBP-2 transactions, and a Command_Block_Agent 
address which is the base address of additional registers at the target. 
An SBP-2 target may have multiple "logical units" which share a 
Management_Agent register but have separate Command_Block_Agent 
registers.  Furthermore, there may be multiple IEEE 1212 units on a node 
which don't or do share the Management_Agent register.

After each bus reset, an SBP-2 initiator which wants to continue the 
session needs to reconnect with the target.  Reconnect is very similar 
to login, except there is no response data involved, only an ORB and 
status data.

A SCSI write transaction via SBP-2 works like this:
   1. The initiator makes a command ORB and a data buffer available in 
its memory (or in the memory of a third node, but this protocol feature 
is not used in practice).  The command ORB contains among else the SCSI 
request block, showing a flavor of SCSI WRITE requests, and the address 
of the data buffer.  The data buffer may be one chunk of memory or be 
organized as a scatter-gather list (i.e. many separate chunks of memory 
and a table of addresses of all chunks).
   2. The initiator writes the address of the command ORB to one of the 
target's Command_Block_Agent registers.
   3. The target fetches the command ORB, evaluates the request block in 
it, and starts to execute the contained SCSI command.
   4. Since it is a SCSI write transaction, the target reads the 
transaction data from the data buffer(s) whose address was specified in 
the command ORB and writes the data to its backing storage.  This may 
involve a large number of 1394 read transactions.
   5. After successful or unsuccessful completion, the target writes 
status to the initiator's status FIFO according to the address given in 
the login ORB.  This completes the SCSI transaction.
In SBP-3, this process is a little bit optimized by the possibility to 
directly write the command ORB to a target register, i.e. combine step 2 
and 3 into a single step.
Furthermore, SBP-2 and SBP-3 allow command ORBs to be combined into a 
linked list to which the initiator dynamically appends new command ORBs 
while the target is busy executing previous SCSI commands.

To summarize the answer to your question:

   - FCP uses two registers on each node at known fixed addresses.  FCP 
provides schemes to share these registers between units and applications.

   - IIDC cameras announce the base address of there registers in their 
config ROM.  IIDC controllers don't have registers because the protocol 
doesn't need any.

   - SBP-2 targets announce the base address of a management register in 
their config ROM.  Further addresses at the target, at the initiator, 
and potentially at third nodes, are subsequently announced in respective 
SBP-2 management requests.

BTW, ieee1394.wiki.kernel.org has links to the IIDC spec and to the last 
publicly available SBP-2 and SBP-3 drafts.

> Writes to host addresses are also used to report events where low latency 
> is wanted. (Ie. the device is commanded to do something, reports "done" 
> later, and the next command is immediately queued, to maximize process 
> throughput.)

As you can imagine, FCP and SBP-2 allow for this too.  IIDC doesn't; 
status must either be provided directly in the 1394 transaction response 
i.e. within the 1394 split transaction timeout, or the controller needs 
to poll camera registers.  (I don't know if the latter method is 
actually used in IIDC.)

> On a related note, how hard is it to set up a listener loop to listen for 
> packets on these addresses? (A typical system might have 3-6 such devices 
> sending to their unique host addresses, with different devices possibly 
> handled by a couple different instances of my application.)

In userspace, you do that either via libraw1394's "arm" API (address 
range mapping) or via <linux/firewire-cdev.h>'s FW_CDEV_IOC_ALLOCATE 
ioctl() together with read() and presumably select or poll or epoll.

In kernelspace, a driver registers an address range and response handler 
callback with the ieee1394 core or firewire-core.

Regardless whether you do it in userspace or kernelspace, you need to 
keep some caveats in mind if your host contains OHCI-1394 link layer 
hardware:
   - The address range below 0x0001,0000,0000 is served by the 
controller's "physical response unit".  You don't get any interrupts 
there, and 1394 addresses are mapped 1:1 to physical addresses at the 
PCI bus.
   - The address range below 0xffff,0000,0000 is subject to PCI posted 
writes:  1394 write requests in that area will always be immediately 
answered by ack_complete, and then the controller will try to write the 
request either by its physical DMA unit or the asynchronous request 
receive DMA unit.  I.e. the requester can only assume that the write 
request was successful.
This is documented in OHCI 1.1 section 1.5.

The SBP-2 kernel drivers place ORBs and data buffers into the physical 
address range for best throughput at least CPU usage.  Userspace drivers 
cannot utilize physical DMA because there is no userspace interface for 
the necessary address mapping.

Kernelspace as well as userspace drivers can use the address range which 
involves PCI write posting and unified write transactions if write 
failures aren't an issue or are detected and recovered from at a higher 
protocol level.

> I'd like to do 
> this in user space but could write a small kernel driver if necessary.

You should only consider a kernel driver if you can't afford the context 
switches or if the kernel--userspace APIs are insufficient.  If you 
decide for a kernel driver, better implement it on top of firewire-core 
rather than ieee1394 because the latter one does not have a long-term 
future and doesn't receive substantial bug fixes anymore.
-- 
Stefan Richter
-=====-==--= =--- ====-
http://arcgraph.de/sr/



