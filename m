From: Dan Dennedy <dan@dennedy.org>
Subject: Re: Question about AV/C
Date: Mon, 10 Jul 2006 18:56:06 -0700
References: <002201c6a0e2$48f5a8f0$6700a8c0@xingqq>
In-Reply-To: <002201c6a0e2$48f5a8f0$6700a8c0@xingqq>
MIME-Version: 1.0
Message-Id: <200607101856.06268.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 06 July 2006 2:55 am, Xing Qianqian(Henry) wrote:
> DV is connected to the 1394 card. When press the DV record button, the 1394
> card should get the RECORD  AV/C command automatically. 

Really? I am not certain this is the case, but I have never investigated 
whether a camera acts as an AV/C controller.

> But when I debug this function, I found no RECORD command 
> received. But I can get the response from DV after
> I send some AV/C command to DV. So maybe some interaction between the DV
> and 1394 card should be taken firstly?

Yes, you need to modify the config rom to indicate the Linux host is AV/C 
subunit VCR compliant. Then, you need to be running software that implements 
FCP. There is an example of VCR target mode app in libavc1394: 
http://sourceforge.net/projects/libavc1394


-- 
+-DRD-+



