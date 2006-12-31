Message-ID: <59ad55d30612310939s6cd36ad3s2369bf66bbe90471@mail.gmail.com>
Date: Sun, 31 Dec 2006 18:39:06 +0100
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [rfc PATCH] firewire: put old and new stack into same Kconfig
	submenu
In-Reply-To: <tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
	<tkrat.b7fadab12b84dbaa@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 12/31/06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
>   ? ?    <M> IEEE 1394 (FireWire) support (JUJU alternative stack, experim? ?
>   ? ?    <M>   Support for OHCI firewire host controllers                 ? ?
>   ? ?    <M>   Support for storage devices (SBP-2 protocol driver)        ? ?
>   ? ?    <M> IEEE 1394 (FireWire) support                                 ? ?
>   ? ?    ---   Subsystem Options                                          ? ?
>   ? ?    [ ]   Excessive debugging output                                 ? ?
...

Makes a lot of sense.

Signed-off-by: Kristian Hoegsberg <krh@redhat.com>



