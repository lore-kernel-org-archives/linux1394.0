From: Darren Williams <dsw@gelato.unsw.edu.au>
Subject: Sbp2 oops on hotplug disconnect
Message-ID: <20040212045651.GA10299@cse.unsw.EDU.AU>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 11 20:58:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: IEEE 1394 <linux1394-devel@lists.sourceforge.net>

Hi List
I have just started playing around with an Apple iPod that connects to
Linux via sbp2 firewire interface.

I can attach the device, mount and read it, however when I umount it
then remove it I get an oops about 5 seconds later. I have tried
several things to debug.

Turned on debugging in the spb2 module, output can be found below.
When I load the module I pass 'serialize_io=1'
Turned of preemption in the kernel

However the oops is 100% reproducible every time.
I have posted a couple of oopses and /var/log/messages at

http://quasar.cse.unsw.edu.au/~dsw/public-files/iPod-debug/

Kernel 2.6.2
Driver OHCI
Do not have OHCI chip info at the moment

Unloading the sbp2 module is not an option since it crashes the whole
module system.

ksymoops 2.4.3 on i686 2.6.2.  Options used
     -V (default)
     -K (specified)
     -l /proc/modules (default)
     -o /lib/modules/2.6.2/ (default)
     -m /usr/src/linux/System.map (default)

No modules in ksyms, skipping objects
No ksyms, skipping lsmod
Feb 10 20:26:00 supernova kernel: Unable to handle kernel paging request at virtual address eb77bbf8
Feb 10 20:26:00 supernova kernel: c02aeca3
Feb 10 20:26:00 supernova kernel: *pde = 004da067
Feb 10 20:26:00 supernova kernel: Oops: 0000 [#1]
Feb 10 20:26:00 supernova kernel: CPU:    1
Feb 10 20:26:00 supernova kernel: EIP:    0060:[<c02aeca3>]    Not tainted
Using defaults from ksymoops -t elf32-i386 -a i386
Feb 10 20:26:00 supernova kernel: EFLAGS: 00010292
Feb 10 20:26:00 supernova kernel: eax: eb77bbf8   ebx: f4946ef8   ecx: eb77b000   edx: f4249ef0
Feb 10 20:26:00 supernova kernel: esi: eb77bbf8   edi: c0421760   ebp: e3831ee8   esp: e3831edc
Feb 10 20:26:00 supernova kernel: ds: 007b   es: 007b   ss: 0068
Feb 10 20:26:00 supernova kernel: Stack: f4946ef8 f4946ef8 eaaf1f10 e3831f08 f8a803c8 eb77bbf8 00000001 00f06033 
Feb 10 20:26:00 supernova kernel:        f4946ef8 f4946ef8 f2438e4c e3831f3c f8a7fac8 f4946ef8 00010c00 f771583c 
Feb 10 20:26:00 supernova kernel:        f4d726d8 f4d726d8 eaaf1f10 ec8d7664 0000006b f4c0be34 f2438e4c c0421760 
Feb 10 20:26:00 supernova kernel:  [<f8a803c8>] sbp2_remove_device+0x20b/0x210 [sbp2]
Feb 10 20:26:00 supernova kernel:  [<f8a7fac8>] sbp2_update+0x14f/0x151 [sbp2]
Feb 10 20:26:00 supernova kernel:  [<c02c04f0>] nodemgr_probe_ne_cb+0x86/0x8a
Feb 10 20:26:01 supernova kernel:  [<c0278ea7>] bus_for_each_dev+0x92/0xd6
Feb 10 20:26:01 supernova kernel:  [<c02c05a2>] nodemgr_node_probe+0x4e/0x129
Feb 10 20:26:01 supernova kernel:  [<c02c046a>] nodemgr_probe_ne_cb+0x0/0x8a
Feb 10 20:26:01 supernova kernel:  [<c02c06f0>] nodemgr_do_irm_duties+0x73/0x125
Feb 10 20:26:01 supernova kernel:  [<c02c09b0>] nodemgr_host_thread+0x149/0x196
Feb 10 20:26:01 supernova kernel:  [<c02c0867>] nodemgr_host_thread+0x0/0x196
Feb 10 20:26:01 supernova kernel:  [<c0107219>] kernel_thread_helper+0x5/0xb
Feb 10 20:26:01 supernova kernel: Code: 8b 06 8b 40 74 8b 10 85 d2 74 2b bb 00 e0 ff ff 21 e3 83 43 

>>EIP; c02aeca2 <scsi_device_put+e/70>   <=====
Code;  c02aeca2 <scsi_device_put+e/70>
00000000 <_EIP>:
Code;  c02aeca2 <scsi_device_put+e/70>   <=====
   0:   8b 06                     mov    (%esi),%eax   <=====
Code;  c02aeca4 <scsi_device_put+10/70>
   2:   8b 40 74                  mov    0x74(%eax),%eax
Code;  c02aeca6 <scsi_device_put+12/70>
   5:   8b 10                     mov    (%eax),%edx
Code;  c02aeca8 <scsi_device_put+14/70>
   7:   85 d2                     test   %edx,%edx
Code;  c02aecaa <scsi_device_put+16/70>
   9:   74 2b                     je     36 <_EIP+0x36>
Code;  c02aecac <scsi_device_put+18/70>
   b:   bb 00 e0 ff ff            mov    $0xffffe000,%ebx
Code;  c02aecb2 <scsi_device_put+1e/70>
  10:   21 e3                     and    %esp,%ebx
Code;  c02aecb4 <scsi_device_put+20/70>
  12:   83 43 00 00               addl   $0x0,0x0(%ebx)
  
  Hope this helps 
  
  Darren
 
--------------------------------------------------
Darren Williams <dsw AT gelato.unsw.edu.au>
Gelato@UNSW <www.gelato.unsw.edu.au>
--------------------------------------------------



