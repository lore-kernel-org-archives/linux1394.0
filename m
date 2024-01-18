Date: Wed, 17 Jan 2024 16:00:38 -0800
From: Adam Goldman <adamg@pobox.com>
Subject: Re: Question regarding linux1394 and bug report
Message-ID: <ZahqJTeKy6W2IRix@iguana.24-8.net>
References: <67f8f49f-0e95-49d4-abf5-9cb4692d9dd3@tasossah.com>
 <20240105150222.GA11325@workstation.local>
MIME-Version: 1.0
In-Reply-To: <20240105150222.GA11325@workstation.local>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tasos Sahanidis <tasos@tasossah.com>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>, linux1394-devel@lists.sourceforge.net

Hi Tasos,

Are you sure 2.6.35-rc3 is working? The "fw_working" log doesn't appear 
to include any video transmission.

For reference, a kernel log of successful video transmission is below. I 
used "dvgrab -noavc -guid 080046010261a1ff -d 1 -f avi /tmp/foo.avi" 
with a DCR-TRV120 in camera mode with no tape. (Of course, you would use 
-guid 00808801035809f1 with your GR-D20E.) Specifying the GUID prevents 
AV/C probing from cluttering the log. The computer reads '0900 oMPR and 
'0904 oPCR0 twice, and it sees that there is a broadcast connection on 
channel 63. At this time it will modify its own iPCR, but there is no 
Firewire transaction for this. Then the live video is received in a 
series of isochronous packets. Finally it reads oMPR and oPCR0 again - I 
don't know why. The dvgrab console output is ""/tmp/foo001.avi":     
3.62 MiB 30 frames timecode 45:85:85.45 date 2024.01.17 02:09:26".


[ 3071.907306] firewire_ohci 0000:02:00.0: IRQ 00000021 AR_resp AT_req
[ 3071.908198] firewire_ohci 0000:02:00.0: AR spd 0 tl 29, ffc0 -> ffc1, ack_complete, QR resp = 3fffff01
[ 3071.908933] firewire_ohci 0000:02:00.0: AT spd 0 tl 29, ffc1 -> ffc0, pending/cancelled, QR req, fffff0000900
[ 3071.909872] firewire_ohci 0000:02:00.0: IRQ 00000021 AR_resp AT_req
[ 3071.910637] firewire_ohci 0000:02:00.0: AR spd 0 tl 2a, ffc0 -> ffc1, ack_complete, QR resp = c03f3c7a
[ 3071.911367] firewire_ohci 0000:02:00.0: AT spd 0 tl 2a, ffc1 -> ffc0, pending/cancelled, QR req, fffff0000904
[ 3071.916497] firewire_ohci 0000:02:00.0: IRQ 00000021 AR_resp AT_req
[ 3071.917394] firewire_ohci 0000:02:00.0: AR spd 0 tl 2b, ffc0 -> ffc1, ack_complete, QR resp = 3fffff01
[ 3071.918160] firewire_ohci 0000:02:00.0: AT spd 0 tl 2b, ffc1 -> ffc0, pending/cancelled, QR req, fffff0000900
[ 3071.920769] firewire_ohci 0000:02:00.0: IRQ 00000001 AT_req
[ 3071.921708] firewire_ohci 0000:02:00.0: IRQ 00000020 AR_resp
[ 3071.922565] firewire_ohci 0000:02:00.0: AT spd 0 tl 2c, ffc1 -> ffc0, ack_pending , QR req, fffff0000904
[ 3071.923424] firewire_ohci 0000:02:00.0: AR spd 0 tl 2c, ffc0 -> ffc1, ack_complete, QR resp = c03f3c7a
[ 3071.970373] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.001624] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.032874] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.064133] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.095369] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.126625] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.157879] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.189119] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.220383] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.251631] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.282874] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.314132] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.345378] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.376624] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.407877] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.439120] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.470386] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.501620] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.532878] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.564137] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.595372] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.626629] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.657873] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.689137] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.720373] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.751628] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.782883] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.814083] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.845379] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.876629] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.907890] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.939125] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3072.970382] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.001640] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.032889] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.064094] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.095385] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.126640] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.157886] firewire_ohci 0000:02:00.0: IRQ 00000080 IR
[ 3073.163316] firewire_ohci 0000:02:00.0: IRQ 00000021 AR_resp AT_req
[ 3073.164037] firewire_ohci 0000:02:00.0: AR spd 0 tl 2d, ffc0 -> ffc1, ack_complete, QR resp = 3fffff01
[ 3073.164616] firewire_ohci 0000:02:00.0: AT spd 0 tl 2d, ffc1 -> ffc0, pending/cancelled, QR req, fffff0000900
[ 3073.167216] firewire_ohci 0000:02:00.0: IRQ 00000021 AR_resp AT_req
[ 3073.167912] firewire_ohci 0000:02:00.0: AR spd 0 tl 2e, ffc0 -> ffc1, ack_complete, QR resp = c03f3c7a
[ 3073.168481] firewire_ohci 0000:02:00.0: AT spd 0 tl 2e, ffc1 -> ffc0, pending/cancelled, QR req, fffff0000904


-- Adam



