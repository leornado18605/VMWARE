<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

	<xsl:template match="/">
		<html>
			<head>
				<meta charset="UTF-8"/>
				<style>
					table { border-collapse: collapse; width: 70%; margin-top: 10px; }
					th, td { border: 1px solid black; padding: 6px; }
					th {
					color: green;
					font-weight: bold;
					font-size: 25px;
					background-color: #ffdddd;
					text-align: center;
					}
					td {
					font-size: 20px;
					text-align: left;
					}
				</style>
			</head>

			<body>
				<h2>BẢNG LƯƠNG THÁNG 11-2020</h2>

				<xsl:for-each select="congty/donvi">
					<p>
						<b>Mã đơn vị:</b>
						<xsl:value-of select="@madv"/>
					</p>
					<p>
						<b>Tên đơn vị:</b>
						<xsl:value-of select="tendv"/>
					</p>
					<p>
						<b>Điện thoại:</b>
						<xsl:value-of select="dienthoai"/>
					</p>

					<h3>DANH SÁCH NHÂN VIÊN</h3>
					<table>
						<tr>
							<th>SỐ TT</th>
							<th>MÃ NV</th>
							<th>HỌ TÊN</th>
							<th>NGÀY SINH</th>
							<th>HS LƯƠNG</th>
						</tr>

						<!-- Chỉ hiển thị nhân viên có HSLuong >= 3 -->
						<xsl:for-each select="nhanvien[hsLuong &gt;= 3]">
							<tr>
								<td>
									<xsl:value-of select="position()"/>
								</td>
								<td>
									<xsl:value-of select="manv"/>
								</td>
								<td>
									<xsl:value-of select="hoten"/>
								</td>
								<td>
									<xsl:value-of select="ngaysinh"/>
								</td>
								<td>
									<xsl:value-of select="hsLuong"/>
								</td>
							</tr>
						</xsl:for-each>
					</table>

					<p>
						<b>THỦ TRƯỞNG ĐƠN VỊ</b>
					</p>
				</xsl:for-each>
			</body>
		</html>
	</xsl:template>

</xsl:stylesheet>
