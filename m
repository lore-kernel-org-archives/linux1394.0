Message-ID: <3346.10.0.0.66.1096759367.squirrel@10.0.0.66>
In-Reply-To: <1978282980.20041002192756@php-site.de>
References: <32897.10.0.0.148.1096727354.squirrel@10.0.0.148>
    <1978282980.20041002192756@php-site.de>
Subject: Any examples of using ARM? Was: Can a firewire device write to 
     local memory?  
From: "Brian Wagener" <brian@forceconstant.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct  2 16:28:16 2004
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Matthias =?iso-8859-1?Q?H=E4nel?= <matthias@php-site.de>

Yes this device is not IIDC compatable, and yes this ARM is exactly what I
need, I didn't know about it since it is undocumented.  So I know what I
need to do now is if anyone has any examples of its use.  What I need to
do is.
1) Create a arm_tag_handler to call a callback function when the address
is written to.
2) Call raw1394_arm_register() to allocate the space in kernel.
3) Call iterate_loop in the event loop of the program.
4) And when the callback gets activated, call raw1394_get_buf() to copy
data from kernel space to local space.

Do you think I will have any problems allocating 2MB of space?

Thanks in Advance,
Brian

> Hello Brian,
>
> Attachments: <none>
> Saturday, October 2, 2004, 4:29:14 PM, you wrote:
>
>> I am writing some firewire code to control a custom camera type device
>> using libraw1394.  It has a register named IMAGE_WRITE_DATA_ADDRESS,
>> which
>> from what I understand from reading the docs for it, is where you can
>> put
>> a local memory pointer, then the ieee1394 device will automatically
>> store
>> data there, but I didn't know that this could even be done with
>> firewire.
>> If you think it is possible what kind of address do you think should be
>> put there?  Below is the snippets from the documentation I have about
>> this
>> feature.
> In normal cases you will not need to write any code for your digital
> camera, since there is a library called libdc1394 that does fullfill
> the IIDC 1.30 secs. If your camera is not IIDC compliant you may use
> libraw1394 for this purpose. If your transfer method is asynchronous
> write take a look at the ARM-feature (address range mapping)of the
> raw1394 driver.
>
>> "Image data can be sent to a host computer via the 1394 interface.  The
>> data is sent via a series of asynchronous block write transactions into
>> the node address space of the host computer.  The camera is informed as
>> to
>> where the data through the use of the IMAGE_WRITE_DATA_ADDRESS"
> That sounds like IIDC 1.30.
>
> I hope that helps.
>
> cheers
> Matthias
>
>





