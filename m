Message-ID: <59ad55d30705310651l200263a5o755c538be60a0bb1@mail.gmail.com>
Date: Thu, 31 May 2007 09:51:16 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: Disabing cycle master on OHCI adapters
In-Reply-To: <465E7407.8010009@joow.be>
MIME-Version: 1.0
References: <465E7407.8010009@joow.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

On 5/31/07, Pieter Palmers <pieterp@joow.be> wrote:
> I was browsing to the suspend-to-RAM patch, and saw the following line:
>
> +       reg_write(ohci, OHCI1394_LinkControlSet,
> +                 OHCI1394_LinkControl_rcvSelfID |
> +                 OHCI1394_LinkControl_cycleTimerEnable |
> +                 OHCI1394_LinkControl_cycleMaster);
>
>
> This gives me the idea that it is possible to prevent the OHCI adapter
> from becoming cycle master. Last time I read  the spec I couldn't find a
> conclusive answer whether this is possible or not (as far as I can
> remember).

It certainly is possible; what the bit controls is whether the
controller sends out cycle start packages if it's the root node.  If
you want a different cycle master, it's not enough to disable this
bit, as that will just leave the bus without a cycle master if the
device (or some other CM capable device) becomes root.  You need to
change the way the root node is chosen.  And of course, if we're in a
topology where another node is the bus manager, we can't control this,
but for the simple linux<->device setup, we can decide how the root is
chosen.

The algorithm for picking the root now right now is pretty simple: if
a CM capable device is already root, then don't change that.
Otherwise, make the local Linux node root.  As of 1394a, there is a
field in the bus information block that specifies the accuracy of the
cycle clock for the device, and the idea is that the BM should look at
this field for all CM capable devices and pick the most accurate for
the CM role.  I don't know how well this is supported in decvices, but
it would be interesting to look at bus info blocks for a few devices -
if you can get this for the devices you have, that would be
interesting (it's the first 5 quadlets in the config rom).  I have a
FireWire Solo here and a couple of OXFW970 based devices, I'll take a
look at their bus info blocks.

If it turns out that the cycle clock accuracy is not useful, we could
fall back to just preferring a CM capable AV/C device over the local
node if such a device is present on the bus.

Kristian



