Message-ID: <20040302081523.21716.qmail@web21106.mail.yahoo.com>
From: "Phani Babu G." <phani_babu_99@yahoo.com>
Subject: Bus Info Block & Node Capabilities
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-957610569-1078215323=:21581"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 00:29:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-957610569-1078215323=:21581
Content-Type: text/plain; charset=us-ascii

Hi All,
 
I would like to know if there is any specific reason for defaulting some of the node capabilities instead of determining the node capabilities from the Bus Options regiester and then updating the same in the Bus Info Block.
 
This is there in add_host(struct hpsb_host *host) in csr.c  
 
 bus_info[1] = __constant_cpu_to_be32(0x31333934);
 bus_info[2] = cpu_to_be32(x = (1 << CSR_IRMC_SHIFT) |
                                  (1 << CSR_CMC_SHIFT) |
                                  (1 << CSR_ISC_SHIFT) |
                                  (0 << CSR_BMC_SHIFT) |
                                  (0 << CSR_PMC_SHIFT) |
                                  (0 << 24)|
                                  (host->csr.cyc_clk_acc << CSR_CYC_CLK_ACC_SHIFT) |
                                  (host->csr.max_rec << 12) |
                                  (0 << CSR_MAX_ROM_SHIFT) |
                                  (host->csr.generation <<  7)  |
                                  (host->csr.lnk_spd));
        bus_info[3] = cpu_to_be32(host->csr.guid_hi);
        bus_info[4] = cpu_to_be32(host->csr.guid_lo);

Regards,
Phani


---------------------------------
Do you Yahoo!?
Yahoo! Search - Find what you’re looking for faster.
--0-957610569-1078215323=:21581
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<DIV>Hi All,</DIV>
<DIV>&nbsp;</DIV>
<DIV>I would like to know if there is any specific reason for defaulting some&nbsp;of the&nbsp;node capabilities&nbsp;instead of determining the node capabilities from the&nbsp;Bus Options regiester and then updating the same&nbsp;in the Bus Info Block.</DIV>
<DIV>&nbsp;</DIV>
<DIV>This is there&nbsp;in add_host(struct hpsb_host *host) in csr.c &nbsp;</DIV>
<DIV>&nbsp;</DIV>
<DIV>&nbsp;bus_info[1] = __constant_cpu_to_be32(0x31333934);<BR>&nbsp;bus_info[2] = cpu_to_be32(x = (1 &lt;&lt; CSR_IRMC_SHIFT) |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (1 &lt;&lt; CSR_CMC_SHIFT) |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (1 &lt;&lt; CSR_ISC_SHIFT) |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (0 &lt;&lt; CSR_BMC_SHIFT)
 |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (0 &lt;&lt; CSR_PMC_SHIFT) |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (0 &lt;&lt; 24)|<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (host-&gt;csr.cyc_clk_acc &lt;&lt; CSR_CYC_CLK_ACC_SHIFT) |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (host-&gt;csr.max_rec &lt;&lt; 12)
 |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (0 &lt;&lt; CSR_MAX_ROM_SHIFT) |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (host-&gt;csr.generation &lt;&lt;&nbsp; 7)&nbsp; |<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; (host-&gt;csr.lnk_spd));<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; bus_info[3] = cpu_to_be32(host-&gt;csr.guid_hi);<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; bus_info[4] = cpu_to_be32(host-&gt;csr.guid_lo);<BR></DIV>
<DIV>Regards,</DIV>
<DIV>Phani</DIV><p><hr SIZE=1>
Do you Yahoo!?<br>
Yahoo! Search - <a href="http://search.yahoo.com/?fr=ad-mailsig-home">Find what you’re looking for faster.</a>
--0-957610569-1078215323=:21581--



