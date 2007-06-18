Message-ID: <59ad55d30706181042q64de5cd1u2d95e32fb36307e@mail.gmail.com>
Date: Mon, 18 Jun 2007 13:42:40 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 3/5 v2] firewire: fw-sbp2: use sdev->hostdata
In-Reply-To: <tkrat.c78a7eb1483e40b6@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.b43f5b2b920f45c6@s5r6.in-berlin.de>
	<tkrat.86a8cf28dc784b39@s5r6.in-berlin.de>
	<1182180417.7928.13.camel@hinata.boston.redhat.com>
	<4676B3FD.9010604@s5r6.in-berlin.de>
	<tkrat.301a907417598815@s5r6.in-berlin.de>
	<tkrat.a1e99d6be46bde93@s5r6.in-berlin.de>
	<tkrat.c78a7eb1483e40b6@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

On 6/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> I wrote:
> ...
> > -     retval = scsi_add_device(host, 0, 0, lun);
> > -     if (retval < 0) {
> > +     sdev = __scsi_add_device(host, 0, 0, lun, sd);
> > +     if (IS_ERR(sdev)) {
>
> We could also stick with scsi_add_device here, omit also the rest of
> thechanges to sbp2_login(), and set sdev->hostdata later in slave_alloc
> instead.  But then...
>
> ...
> >  static int sbp2_scsi_slave_alloc(struct scsi_device *sdev)
> >  {
> > -     struct sbp2_device *sd = (struct sbp2_device *)sdev->host->hostdata;
> > +     struct sbp2_device *sd = sdev->hostdata;
> >
> >       sdev->allow_restart = 1;
>
> ...we would have to keep the old expression here.  However, sd can't be
> embedded into the shost anymore if we want multiple LUs beneath one
> shost.
>
> However, if you like I could retain this patch for now and resend it as
> part of a multi-LU patch series.

You're doing the multi-LU work? Great, in that case it might make
sense to just sit on this change a little longer and batch it up with
the LU patches.

Kristian



