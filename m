From: Dan Maas <dmaas@maasdigital.com>
Subject: (forw) Re: Problem with dv1394
Message-ID: <20021108172502.A10052@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  8 14:26:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks Piergiorgio, this is a very good bug report.

It looks like you saw a buffer overrun in the reception code. I've
forwarded your message to Dan Dennedy, who handles the reception side
of dv1394 (as well as the linux1394-devel list).

Dan, it looks to me like the segfault occurred in memcpy() inside
frame_put_packet(). Perhaps we need to be more careful about
sanity-checking the DIF block indices?

The only other possibility I can imagine is an initialization or
shutdown race condition- maybe the ir_tasklet ran before the
frame->data pointers were set up, or after they were zeroed in
shutdown(). (we had a bug of this kind once earlier).

Incidentally, I am thinking about porting dv1394 to the new hpsb_iso
interface. The user-space interface would stay the same, except the
kernel side could just call on the generic rawiso code...

Regards,
Dan

* Piergiorgio Sartor (piergiorgio.sartor@nexgo.de) wrote:
> Hello,
> 
> I'm trying to use the new /dev/dv1394 interface with my
> camera, but I run into some (nasty) problem.
> 
> I've a 2.4.19 kernel with the latest ieee1394 drivers
> (from linux1394.org).
> 
> When I try something like:
> 
> cat /dev/dv1394 >file.dv
> 
> I get a fantastic kernel panic, with full system lock...
> (Keyboard LEDs blinking like a xmas tree)
> 
> The attached file contains the last kernel message,
> filtered with "ksymoops -m /boot/System.map".
> 
> I hope it is correct, since I hand copied.
> If you want to verify, I can send a picture of the screen... :-)
> 
> The camera is a Sony DCR-PC110E PAL (so the stream is PAL).
> 
> The 1394 card is a TI chipset based (I do not know exactly which,
> but I can check, if you need), but I'm using the OHCI driver, not
> the PCILynx one (on the 1394 compatibility list was mentioned this
> card works with OHCI).
> 
> No further debug message is given by the dv1394 driver (debug
> level is set as default to 1).
> 
> The output file is always 118784 bytes long (tested 3 times).
> 
> I'm not using devfs.
> 
> The installation is a RH 8.0, but the kernel is taken from
> kernel.org and it is a plain one (no RH patches).
> 
> /dev/dv1394 is 171, 32 (major, minor).
> 
> I think is everything, if you need more info, please let me know.
> If you have any suggestion or reccomendation on how to avoid
> this, I'll appreciate.
> 
> bye,
> 
> -- 
> 
> piergiorgio
> 

> ksymoops 2.4.5 on i586 2.4.19.  Options used
>      -V (default)
>      -k /proc/ksyms (default)
>      -l /proc/modules (default)
>      -o /lib/modules/2.4.19/ (default)
>      -m /boot/System.map (specified)
> 
> Unable to handle kernel NULL pointer dereference at virtual address d093d000
> d08f8ae5
> *pde = 0fcf5067
> Oops: 0002
> CPU:    0
> EIP:    0010:[<d08f8ae5>]    Not tainted
> Using defaults from ksymoops -t elf32-i386 -a i386
> EFLAGS: 00010216
> eax: 00000000   ebx: cf030200   ecx: 00000040   edx: d093cf20
> esi: d09b08f0   edi: d093d000   ebp: cf0c05e0   esp: c0201f38
> ds: 0018   es: 0018   ss: 0018
> Process swapper (pid: 0, stackpage=c0201000)
> Stack: 00000004 d093c980 0000000b d08f8213 d093cf20 d09b0810 000001e0 cd66d000 
>        0000009b 00000000 00000000 c0216b78 fffffff7 00000046 c011c33a cf030200 
>        00000001 c011c1d0 c0216b78 c0216a80 0000000c c0201fac ced05d80 c0109f12 
> Call Trace:   [<d08f8213>] [<c011c33a>] [<c011c1d0>] [<c0109f12>] [<c0106ce0>]
>  [<c010c378>] [<c0106ce0>] [<c0106d03>] [<c0106d82>] [<c0105000>]
> Code: f3 a5 e9 54 ff ff ff c1 e9 02 89 d7 f3 a5 a4 e9 47 ff ff ff 
> 
> 
> >>EIP; d08f8ae5 <[dv1394]__constant_memcpy+c5/100>   <=====
> 
> >>ebx; cf030200 <_end+edf2370/105c51d0>
> >>edx; d093cf20 <[raw1394].bss.end+3c6c9/1186809>
> >>esi; d09b08f0 <[raw1394].bss.end+b0099/1186809>
> >>edi; d093d000 <[raw1394].bss.end+3c7a9/1186809>
> >>ebp; cf0c05e0 <_end+ee82750/105c51d0>
> >>esp; c0201f38 <init_task_union+1f38/2000>
> 
> Trace; d08f8213 <[dv1394]ir_tasklet_func+213/340>
> Trace; c011c33a <tasklet_action+3a/60>
> Trace; c011c1d0 <do_softirq+90/a0>
> Trace; c0109f12 <do_IRQ+92/a0>
> Trace; c0106ce0 <default_idle+0/40>
> Trace; c010c378 <call_do_IRQ+5/d>
> Trace; c0106ce0 <default_idle+0/40>
> Trace; c0106d03 <default_idle+23/40>
> Trace; c0106d82 <cpu_idle+42/60>
> Trace; c0105000 <_stext+0/0>
> 
> Code;  d08f8ae5 <[dv1394]__constant_memcpy+c5/100>
> 00000000 <_EIP>:
> Code;  d08f8ae5 <[dv1394]__constant_memcpy+c5/100>   <=====
>    0:   f3 a5                     repz movsl %ds:(%esi),%es:(%edi)   <=====
> Code;  d08f8ae7 <[dv1394]__constant_memcpy+c7/100>
>    2:   e9 54 ff ff ff            jmp    ffffff5b <_EIP+0xffffff5b>
> Code;  d08f8aec <[dv1394]__constant_memcpy+cc/100>
>    7:   c1 e9 02                  shr    $0x2,%ecx
> Code;  d08f8aef <[dv1394]__constant_memcpy+cf/100>
>    a:   89 d7                     mov    %edx,%edi
> Code;  d08f8af1 <[dv1394]__constant_memcpy+d1/100>
>    c:   f3 a5                     repz movsl %ds:(%esi),%es:(%edi)
> Code;  d08f8af3 <[dv1394]__constant_memcpy+d3/100>
>    e:   a4                        movsb  %ds:(%esi),%es:(%edi)
> Code;  d08f8af4 <[dv1394]__constant_memcpy+d4/100>
>    f:   e9 47 ff ff ff            jmp    ffffff5b <_EIP+0xffffff5b>
> 
>  <0>Kernel panic: Aiee, killing interrupt handler!



