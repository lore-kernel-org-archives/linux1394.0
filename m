Message-ID: <b1d8b0a70807280829w1adfa96an7bd2073f242eb9a4@mail.gmail.com>
Date: Mon, 28 Jul 2008 15:29:10 +0000
From: "Daniel Jircik" <djircik@gmail.com>
Subject: Re: 1394 not initialized on Gentoo
In-Reply-To: <488D6E30.9090905@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15530_266487.1217258950119"
References: <b1d8b0a70807270032r61611509sea89d5bbe80859dc@mail.gmail.com>
	<488C4053.6020402@s5r6.in-berlin.de>
	<b1d8b0a70807272058u5b111e91ud84035f93aefdef@mail.gmail.com>
	<488D65C3.6090105@s5r6.in-berlin.de>
	<488D6E30.9090905@s5r6.in-berlin.de>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

------=_Part_15530_266487.1217258950119
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Stefan
Thanks for all your help, I upgraded kernel and re-installed libraw and
everything works now.

On Mon, Jul 28, 2008 at 6:58 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de>wrote:

> I wrote:
>
>> In that case there _may_ be a problem between the cards and the
>> motherboard's PCI subsystem.  A driver bug cannot be ruled out yet either,
>>
>
> PS:  Given these messages from one of your postings on kino-dev,
>
>> [  130.422163] hub 1-3:1.0: Cannot enable port 2.  Maybe the USB cable is
>>>> bad?
>>>> [  131.433053] hub 1-3:1.0: cannot disable port 2 (err = -110)
>>>> [  132.443924] hub 1-3:1.0: cannot disable port 2 (err = -110)
>>>> [  132.443924] sr 6:0:0:0: Device offlined - not ready after error
>>>> recovery
>>>> [  132.443926] sr 6:0:0:0: rejecting I/O to offline device
>>>> [  132.443926] sr 6:0:0:0: rejecting I/O to offline device
>>>> [  137.432431] hub 1-3:1.0: hub_port_status failed (err = -110)
>>>>
>>> it maybe that also other PCI devices or the kernel in general have
> problems with the motherboard chipset.  Although such errors could perhaps
> also have been caused by the interrupt storms which you got earlier with
> ohci1394.
>
> Anyway, you should check whether you have the latest BIOS.  Also, an update
> to kernel 2.6.26 may be worth a try since your motherboard is fairly new
> hardware.
>
> --
> Stefan Richter
> -=====-==--- -=== ===--
> http://arcgraph.de/sr/
>

------=_Part_15530_266487.1217258950119
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div dir="ltr">Hi Stefan<br>Thanks for all your help, I upgraded kernel and re-installed libraw and everything works now.<br><br><div class="gmail_quote">On Mon, Jul 28, 2008 at 6:58 AM, Stefan Richter <span dir="ltr">&lt;<a href="mailto:stefanr@s5r6.in-berlin.de">stefanr@s5r6.in-berlin.de</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class="Ih2E3d">I wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
In that case there _may_ be a problem between the cards and the motherboard&#39;s PCI subsystem. &nbsp;A driver bug cannot be ruled out yet either,<br>
</blockquote>
<br></div>
PS: &nbsp;Given these messages from one of your postings on kino-dev,<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
[ &nbsp;130.422163] hub 1-3:1.0: Cannot enable port 2. &nbsp;Maybe the USB cable is bad?<br>
[ &nbsp;131.433053] hub 1-3:1.0: cannot disable port 2 (err = -110)<br>
[ &nbsp;132.443924] hub 1-3:1.0: cannot disable port 2 (err = -110)<br>
[ &nbsp;132.443924] sr 6:0:0:0: Device offlined - not ready after error recovery<br>
[ &nbsp;132.443926] sr 6:0:0:0: rejecting I/O to offline device<br>
[ &nbsp;132.443926] sr 6:0:0:0: rejecting I/O to offline device<br>
[ &nbsp;137.432431] hub 1-3:1.0: hub_port_status failed (err = -110)<br>
</blockquote></blockquote></blockquote>
it maybe that also other PCI devices or the kernel in general have problems with the motherboard chipset. &nbsp;Although such errors could perhaps also have been caused by the interrupt storms which you got earlier with ohci1394.<br>

<br>
Anyway, you should check whether you have the latest BIOS. &nbsp;Also, an update to kernel 2.6.26 may be worth a try since your motherboard is fairly new hardware.<div><div></div><div class="Wj3C7c"><br>
-- <br>
Stefan Richter<br>
-=====-==--- -=== ===--<br>
<a href="http://arcgraph.de/sr/" target="_blank">http://arcgraph.de/sr/</a><br>
</div></div></blockquote></div><br></div>

------=_Part_15530_266487.1217258950119--



