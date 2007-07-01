Message-ID: <4687B458.2040804@s5r6.in-berlin.de>
Date: Sun, 01 Jul 2007 16:04:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-sbp2 can not login to momobay
References: <20070630193711.GA10325@suse.de>	<4686DF54.8060705@s5r6.in-berlin.de>
	<20070701124936.GA15561@suse.de>
In-Reply-To: <20070701124936.GA15561@suse.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

Olaf Hering wrote:
> On Sun, Jul 01, Stefan Richter wrote:
>> Olaf Hering wrote:
>>> I installed openSuSE 10.2 onto a momobay CX-1 on my iBook2.
>>> Booting works ok with 2.6.18.8. Sometimes sbp2 can not login to the device,
>>> it needs a few retries.
>> How do these retries happen?
> 
> As you said below, sbp2 does a few login attempts.

Well, sbp2 won't retry on its own.  Apparently there was a bus reset
during or after the 1st unsuccessful login attempt.  Then sbp2's
probe/login function would be re-entered from the ieee1394 nodemgr context.

>> Possible fixes:
>>
>>   - If a login attempt is answered with "Access denied", send a logout.
>>     (We can't try a reconnect because we can't take over OpenFirmware's
>>     login ID and status FIFO.)
> 
> How can I send a logout?

Argh, looking once more into the spec I see that we can't send a logout.

The logout requires the login_ID of the previous login, which we don't
have.  The only chances to get out of this are if

  - either the OpenFirmware logs out on its own as soon as it loaded
    the kernel from the boot disk (then my hypothesis about that "Access
    Denied" status wouldn't apply in the first place),

  - or we wait until after "reconnect_hold + 2" seconds before login
    (alas we don't know how long it is; I could research on my CX-1 how
    long it could be at maximum),

  - or we *retry* login until after "reconnect_hold + 2" seconds, which
    unfortunately is what you just tested with your patch (see also
    comments below),

  - or we try writing to the RESET_START core CSR register.  SBP-2
    says that it /should/ have the same effect on an SBP-2 target as a
    power reset, and that nodes who own a valid login should be allowed
    to trigger this.  The good thing about it is that we don't need to
    know the login_ID of OpenFirmware's login.

> 2.6.18 behaves the same on a G5. Using the
> firmware bootmenu makes no difference.
> I have not seen this with the LMP Rayo on the G5.

The Rayo's firmware is obviously more forgiving about login when a
reconnect is expected.

>>   - Use longer delays between login retries, in hope that the old login
>>     is eventually invalidated.  Alas we don't know which reconnect_hold
>>     period was negotiated by the OpenFirmware.
>>
>> The second one is easy for you to test:  In fw-sbp2.c::sbp2_login(),
>> replace "DIV_ROUND_UP(HZ, 5)" by for example HZ.  You can in addition
>> raise the limit of sd->retries there.
> 
> I tried this patch. It does not help, see below.
> 
> Index: linux-2.6/drivers/firewire/fw-sbp2.c
> ===================================================================
> --- linux-2.6.orig/drivers/firewire/fw-sbp2.c
> +++ linux-2.6/drivers/firewire/fw-sbp2.c
> @@ -558,8 +558,9 @@ static void sbp2_login(struct work_struc
>  
>         if (sbp2_send_management_orb(unit, node_id, generation,
>                                      SBP2_LOGIN_REQUEST, lun, &response) < 0) {
> -               if (sd->retries++ < 5) {
> -                       schedule_delayed_work(&sd->work, DIV_ROUND_UP(HZ, 5));
> +               if (sd->retries++ < 42) {
> +                       fw_error("retry %u\n", sd->retries);
> +                       schedule_delayed_work(&sd->work, HZ);
>                 } else {
>                         fw_error("failed to login to %s\n",
>                                  unit->device.bus_id);
> 
[...]
> scsi0 : SBP-2 IEEE-1394
> firewire_sbp2: Workarounds for node fw1.0: 0x6 (firmware_revision 0x002800, model_id 0x001010)
> firewire_core: created new fw device fw1 (0 config rom retries)
> firewire_core: phy config: card 0, new root=ffc1, gap_count=5
[...]
> firewire_sbp2: orb reply timed out, rcode=0x11

RCODE_CANCELLED.  I don't know why.  Perhaps there was a slightly
different timing than in the session logged in your other post.

> firewire_sbp2: retry 1
> Freeing unused kernel memory: 192k init
> firewire_sbp2: management write failed, rcode 0x10
> firewire_sbp2: retry 1
> firewire_sbp2: management write failed, rcode 0x10
> firewire_sbp2: retry 2
[...]

RCODE_SEND_ERROR.  The bus or at least the Momobay seems to be in
complete disarray at this moment.  (Unless that's a bug in lower-level
driver code.)  Not even a logout request could be written in such a
situation.

There are things which might have an influence on this timing (?) issue
with the very first login attempt:

  - Add a small delay to schedule_delayed_work in fw-sbp2.c::sbp2_probe.

  - Let fw-sbp2 use an own workqueue instead of the shared one.  We have
    to move sbp2_login out of the shared workqueue anyway because some
    things that happen there, like SCSI Inquiry, take potentially too
    much time to be tolerable in the shared workqueue.  This would also
    parallelize fw-sbp2's vs. fw-core's workqueue jobs, although I'm not
    sure whether that would actually be an improvement.
-- 
Stefan Richter
-=====-=-=== -=== ----=
http://arcgraph.de/sr/



