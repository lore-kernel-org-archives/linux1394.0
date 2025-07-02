Date: Wed, 02 Jul 2025 18:43:04 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: Re: Fwd: Adding timeouts to device access?
In-Reply-To: <20250629140119.GA93828@workstation.local>
References: <CACsxjPaHOUFB_p64ze49NazAmdiJg7frL2pAjQyUmvheZssJCA@mail.gmail.com>
 <CACsxjPZcUbe2ZwyWqLq_hVHzahJrn9v0fXSLKAccgwADH5v6SQ@mail.gmail.com>
 <CACsxjPbD4H=GUqkK8JhwithvZybrfokduEC+wnozn_awdHyOSg@mail.gmail.com>
 <20250629024836.GA16759@workstation.local>
 <CACsxjPY-Tw=W5X-YR340wKiMNJZHh=dE+Kkys4+7=vsd-=LQ+Q@mail.gmail.com>
 <20250629140119.GA93828@workstation.local>
Message-ID: <B0C09AAC-106A-4112-8D65-40004B8C2B28@paranoici.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary=----7L7BCR07UXXH5JCI131JF7742Z5MIA
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Takashi Sakamoto <o-takashi@sakamocchi.jp>, nospam@kota.moe

------7L7BCR07UXXH5JCI131JF7742Z5MIA
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I am observing similar problems reported already to the list also with Ager=
e but with FW643 and FW643E chipsets.

Similarity here is OPs probes with unloading firewire-ohci. I am doing same=
 attempts to restore detection of devices. And truely I couldn't find a pat=
tern what combination works. And sometimes modprobe -r firewire-ohci hangs =
for me as well and also normal reboot in that case hangs as well.

I just do 10seconds power button then.

So there seem to be some pattern with Agere chipsets not cooperating.

May I ask OP: which kernel version are you on?


On June 29, 2025 2:01:19 PM UTC, Takashi Sakamoto <o-takashi@sakamocchi.jp> wr=
ote:
>Hi,
>
>On Sun, Jun 29, 2025 at 02:32:49PM +1000, =E5=B0=8F=E5=A4=AA wrote:
>> The Firewire adapter is an old HP HI349 PCIe card (lspci info below), and
>> it's connected to an M-Audio Profire 610 audio interface.
>> CPU is a AMD 3960X on a TRX40 PRO WIFI motherboard
>
>This is the first time I've been involved with Agere FW533. Anyway
>thanks for the information.
>
>> The hardware generally only stops responding when lights or exhaust fans
>> are turned off on the same electrical circuit as the computer, but it's
>> very infrequent. Perhaps from EMI or a voltage spike...?
>> I originally had a generic chinese adapter (don't have lspci details,
>> sorry) that I swapped out because it was a much more frequent issue on t=
hat
>> one, and it mostly went away with the HP adapter.
>>=20
>> After the failure occurs, I have to power cycle the computer a few times
>> before everything is working again (for both fw0 and fw1 devices to be
>> detected).
>> If I don't keep on power cycling until it works again, but instead:
>>  1. Disconnect the Profire 610 (fw1)
>>  2. Immediately power cycle
>>  3. --> The Firewire adapter (fw0) gets detected fine
>>  4. Unload firewire_ohci (modprobe -r firewire_ohci)
>>  5. Reconnect the Profire 610
>>  6. Load firewire_ohci (modprobe firewire_ohci)
>>  7. --> The Firewire adapter is not detected at all
>>  8. Unload firewire_ohci again (modprobe -r firewire_ohci)
>>  9. Disconnect the Profire 610
>>  10. Load firewire_ohci again (modprobe firewire_ohci)
>>  11. --> The Firewire adapter is detected again
>>=20
>> If I mess around with the combination of reloading the firewire_ohci
>> module, connecting/disconnecting the Profire 610, and probing things with
>> FFADO, eventually a modprobe hangs indefinitely on wait_for_completion()=
 in
>> the kernel with the dmesg logs in my original message.
>> Sometimes it even prevents systemd from powering off the computer (becau=
se
>> it's waiting for modprobe to exit from a SIGKILL...), which is why I wan=
ted
>> to update the driver
>
>Two kernel messages are in your first post. The first one records that
>the system does not execute interrupt service routine for hardIRQ which
>should be triggered against any command request to transfer asynchronous p=
acket
>when retrieving the detected node device. The second one records that the
>reference count of fw_card instance could not reach zero even if waiting so
>long when modprobe(8) executes the delete_module system call.
>
>I guess the cause of later message is the lost of hardIRQ in the first
>message, however, I would like you to compare timestamps for these
>messages.
>
>
>Thanks
>
>Takashi Sakamoto
>
>
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel

------7L7BCR07UXXH5JCI131JF7742Z5MIA
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head></head><body><div dir=3D"auto">Hi,<br><br>I am observing simila=
r problems reported already to the list also with Agere but with FW643 and =
FW643E chipsets.<br><br>Similarity here is OPs probes with unloading firewi=
re-ohci. I am doing same attempts to restore detection of devices. And true=
ly I couldn't find a pattern what combination works. And sometimes modprobe=
 -r firewire-ohci hangs for me as well and also normal reboot in that case =
hangs as well.<br><br>I just do 10seconds power button then.<br><br>So ther=
e seem to be some pattern with Agere chipsets not cooperating.<br><br>May I=
 ask OP: which kernel version are you on?<br></div><br><br><div class=3D"gm=
ail_quote"><div dir=3D"auto">On June 29, 2025 2:01:19 PM UTC, Takashi Sakam=
oto &lt;o-takashi@sakamocchi.jp&gt; wrote:</div><blockquote class=3D"gmail_quo=
te" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204, 204=
, 204); padding-left: 1ex;">
<pre class=3D"k9mail"><div dir=3D"auto">Hi,<br><br>On Sun, Jun 29, 2025 at =
02:32:49PM +1000, =E5=B0=8F=E5=A4=AA wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin: 0pt 0pt 1ex 0.8ex; border-left: 1px solid #729=
fcf; padding-left: 1ex;"><div dir=3D"auto">The Firewire adapter is an old H=
P HI349 PCIe card (lspci info below), and<br>it's connected to an M-Audio P=
rofire 610 audio interface.<br>CPU is a AMD 3960X on a TRX40 PRO WIFI mothe=
rboard<br></div></blockquote><div dir=3D"auto"><br>This is the first time I=
've been involved with Agere FW533. Anyway<br>thanks for the information.<b=
r><br></div><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 1ex =
0.8ex; border-left: 1px solid #729fcf; padding-left: 1ex;"><div dir=3D"auto=
">The hardware generally only stops responding when lights or exhaust fans<=
br>are turned off on the same electrical circuit as the computer, but it's<=
br>very infrequent. Perhaps from EMI or a voltage spike...?<br>I originally=
 had a generic chinese adapter (don't have lspci details,<br>sorry) that I =
swapped out because it was a much more frequent issue on that<br>one, and i=
t mostly went away with the HP adapter.<br><br>After the failure occurs, I =
have to power cycle the computer a few times<br>before everything is workin=
g again (for both fw0 and fw1 devices to be<br>detected).<br>If I don't kee=
p on power cycling until it works again, but instead:<br> 1. Disconnect the=
 Profire 610 (fw1)<br> 2. Immediately power cycle<br> 3. --&gt; The Firewir=
e adapter (fw0) gets detected fine<br> 4. Unload firewire_ohci (modprobe -r=
 firewire_ohci)<br> 5. Reconnect the Profire 610<br> 6. Load firewire_ohci =
(modprobe firewire_ohci)<br> 7. --&gt; The Firewire adapter is not detected=
 at all<br> 8. Unload firewire_ohci again (modprobe -r firewire_ohci)<br> 9=
. Disconnect the Profire 610<br> 10. Load firewire_ohci again (modprobe fir=
ewire_ohci)<br> 11. --&gt; The Firewire adapter is detected again<br><br>If=
 I mess around with the combination of reloading the firewire_ohci<br>modul=
e, connecting/disconnecting the Profire 610, and probing things with<br>FFA=
DO, eventually a modprobe hangs indefinitely on wait_for_completion() in<br=
>the kernel with the dmesg logs in my original message.<br>Sometimes it eve=
n prevents systemd from powering off the computer (because<br>it's waiting =
for modprobe to exit from a SIGKILL...), which is why I wanted<br>to update=
 the driver<br></div></blockquote><div dir=3D"auto"><br>Two kernel messages=
 are in your first post. The first one records that<br>the system does not =
execute interrupt service routine for hardIRQ which<br>should be triggered =
against any command request to transfer asynchronous packet<br>when retriev=
ing the detected node device. The second one records that the<br>reference =
count of fw_card instance could not reach zero even if waiting so<br>long w=
hen modprobe(8) executes the delete_module system call.<br><br>I guess the =
cause of later message is the lost of hardIRQ in the first<br>message, howe=
ver, I would like you to compare timestamps for these<br>messages.<br><br><=
br>Thanks<br><br>Takashi Sakamoto<hr>mailing list linux1394-devel@lists=
rceforge.net<br><a href=3D"https://lists.sourceforge.net/lists/listinfo/lin=
ux1394-devel">https://lists.sourceforge.net/lists/listinfo/linux1394-devel<=
/a><br></div></pre></blockquote></div></body></html>=

------7L7BCR07UXXH5JCI131JF7742Z5MIA--



