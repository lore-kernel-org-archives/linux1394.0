From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: Some Questions about Libraw1394 Please Help
References: <533df3cf050809064860636df9@mail.gmail.com>
In-Reply-To: <533df3cf050809064860636df9@mail.gmail.com>
MIME-Version: 1.0
Message-Id: <200508092141.59635.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  9 15:31:00 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Michal,

Am Dienstag, 9. August 2005 15:48 schrieb Michal Porzuczek:
> I have a camera for which I need to program various commands, like
> when to start recording etc.
You have got a digital camera? Is it iidc conform so you would like to use 
libdc1394 instead. If it is av/c conform there is some library for this kind 
of devices, I think. If it is proprietary you will have to stick here with 
libraw1394 ;) 

> I need to send messages in the form:
>
> Command         Message Length       Data                                
> Chksum 0x01 0x01         0x0A 0x00                0x00 0xFF 0xFF 0x00 0x00 
>  0x0A
>
> First of all I'd like to know how I can structure this into the
> quadlet_t variable type.
>
> Furthermore, I was wondering by which method I should send the
> messages. They have to transmitted asyncronously. Do I use
> raw1394_write, raw1394_read, or raw1394_async_send. In the
> raw1394_write and raw1394_read what do I put as the node and node
> address? Is the node just the node I get when I do
> raw1394_get_local_id?
To send data you could use raw1394_write. There is a small tool included in 
the libraw1394 distrubution thats called testlibraw it demonstrates how to 
send data and how to receive it.

best regards
Matthias



